# Benchmark triage below 2.0× NumPy

232 cases to review out of 359 below the cutoff. The performance triage ignore list covers 127.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 52 | 1.160× |
| Other elementwise and scalar operations | 32 | 1.129× |
| Conversion and array protocol | 31 | 0.956× |
| Predicates and comparisons | 23 | 1.107× |
| Reusable output | 21 | 1.272× |
| Broadcast elementwise | 20 | 1.731× |
| Sorting, search and interpolation | 12 | 0.951× |
| Assembly and shape | 11 | 1.130× |
| Reductions and linear algebra | 11 | 1.092× |
| Reversed-row elementwise | 10 | 1.514× |
| Creation and copy | 6 | 1.159× |
| Indexing and assignment | 3 | 1.791× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: divide | 128 × 256, float64, transposed | 17,993.3 | 15,513.1 | 1.160× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 533.1 | 420.8 | 1.267× |
| Column-major output: multiply | 16 × 8, float64, transposed | 546.2 | 422.1 | 1.294× |
| Column-major output: subtract | 16 × 8, float64, transposed | 612.0 | 471.2 | 1.299× |
| Column-major output: add | 16 × 8, float64, transposed | 508.3 | 386.7 | 1.314× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 22,207.1 | 15,515.7 | 1.431× |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,270.7 | 13,051.5 | 1.477× |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,211.4 | 6,025.5 | 1.529× |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,180.7 | 5,995.4 | 1.531× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,714.3 | 6,904.5 | 1.552× |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,425.7 | 6,038.6 | 1.561× |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,361.4 | 5,932.5 | 1.578× |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,265.5 | 5,857.8 | 1.582× |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,370.5 | 5,918.1 | 1.583× |
| Column-major output: greater | 128 × 256, float64, transposed | 9,470.6 | 5,934.0 | 1.596× |
| Column-major output: equal | 128 × 256, float64, transposed | 9,618.5 | 5,998.6 | 1.603× |
| Output reuse: less | 128 × 256, float64, column-major input and output | 9,585.4 | 5,953.1 | 1.610× |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,616.1 | 5,967.8 | 1.611× |
| Column-major output: less | 128 × 256, float64, transposed | 9,684.5 | 5,989.5 | 1.617× |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,711.7 | 5,988.8 | 1.622× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 21,972.8 | 13,195.5 | 1.665× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,973.2 | 5,894.8 | 1.692× |
| Column-major output: floor | 128 × 256, float64, transposed | 11,382.2 | 6,654.7 | 1.710× |
| Column-major output: add | 128 × 256, int64, transposed | 14,094.2 | 8,051.8 | 1.750× |
| Column-major output: invert | 128 × 256, int64, transposed | 10,386.9 | 5,933.6 | 1.751× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 14,078.3 | 8,036.9 | 1.752× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 14,132.8 | 8,032.4 | 1.759× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,139.0 | 8,023.5 | 1.762× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 576.4 | 320.8 | 1.797× |
| Column-major output: divide | 16 × 8, float64, transposed | 605.4 | 334.2 | 1.811× |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,537.0 | 20,604.0 | 1.822× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 13,760.5 | 7,528.1 | 1.828× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 13,803.7 | 7,535.3 | 1.832× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 13,740.8 | 7,477.3 | 1.838× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 560.0 | 304.1 | 1.841× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 13,819.5 | 7,473.2 | 1.849× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,045.2 | 5,366.1 | 1.872× |
| Column-major output: negative | 128 × 256, float64, transposed | 10,323.3 | 5,510.1 | 1.874× |
| Column-major output: add | 16 × 8, int64, transposed | 509.6 | 265.9 | 1.917× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 577.6 | 300.2 | 1.924× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 25,121.8 | 13,055.4 | 1.924× |
| Column-major output: less equal | 16 × 8, float64, transposed | 636.0 | 329.0 | 1.933× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,260.4 | 13,062.5 | 1.934× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 632.2 | 326.6 | 1.936× |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,704.7 | 5,496.2 | 1.948× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 550.8 | 282.6 | 1.949× |
| Column-major output: equal | 16 × 8, float64, transposed | 597.3 | 306.1 | 1.951× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,445.2 | 5,287.5 | 1.975× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 665.3 | 336.4 | 1.978× |
| Column-major output: less | 16 × 8, float64, transposed | 556.2 | 279.9 | 1.987× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 573.4 | 288.4 | 1.988× |
| Column-major output: floor | 16 × 8, float64, transposed | 506.4 | 254.5 | 1.990× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| divmod | 1,024 elements | 10,258.4 | 9,087.6 | 1.129× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,722.5 | 2,382.0 | 1.143× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,144.0 | 11,293.5 | 1.252× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,133.3 | 2,466.3 | 1.270× |
| square | 3 elements | 379.3 | 290.8 | 1.304× |
| sqrt | 1,024 elements | 1,160.7 | 856.6 | 1.355× |
| ceil | 1,024 elements | 624.0 | 423.5 | 1.473× |
| floor | 1,024 elements | 622.9 | 420.3 | 1.482× |
| integer true divide | 1,024 elements, int64 | 2,329.1 | 1,557.9 | 1.495× |
| subtract | 1,024 elements | 811.6 | 533.6 | 1.521× |
| sqrt out | 512 elements | 790.0 | 513.5 | 1.538× |
| integer divide | 1,024 elements, int64 | 2,424.1 | 1,558.2 | 1.556× |
| divide | 1,024 elements | 972.2 | 617.8 | 1.574× |
| true divide | 1,024 elements | 992.7 | 621.8 | 1.596× |
| in-place floor divide | 1,024 elements | 2,060.5 | 1,275.5 | 1.615× |
| integer negative | 1,024 elements, int64 | 548.1 | 334.4 | 1.639× |
| integer operator.true divide | 1,024 elements, int64 | 2,526.9 | 1,527.2 | 1.655× |
| where | 1,024 elements | 1,665.6 | 949.6 | 1.754× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,380.9 | 88,758.3 | 1.762× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,185.8 | 60,461.5 | 1.773× |
| add | 3 elements | 382.6 | 215.3 | 1.777× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,484.9 | 11,516.8 | 1.779× |
| Arguments: round decimals | 8 × 3, float64 | 2,168.1 | 1,212.7 | 1.788× |
| integer add | 1,024 elements, int64 | 707.4 | 392.2 | 1.804× |
| integer subtract | 1,024 elements, int64 | 703.4 | 389.9 | 1.804× |
| integer maximum | 1,024 elements, int64 | 688.3 | 376.1 | 1.830× |
| subtract | 3 elements | 379.9 | 206.0 | 1.844× |
| multiply | 3 elements | 380.9 | 204.0 | 1.867× |
| negative | 1,024 elements | 577.4 | 306.6 | 1.883× |
| integer operator.negative | 1,024 elements, int64 | 613.1 | 322.6 | 1.900× |
| trunc | 1,024 elements | 693.3 | 358.4 | 1.934× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,288.5 | 1,178.5 | 1.942× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ascontiguousarray | 1,024 elements | 83.2 | 87.0 | 0.956× |
| ascontiguousarray | 3 elements | 83.2 | 86.9 | 0.957× |
| asarray | 1,024 elements | 84.3 | 85.3 | 0.988× |
| asarray | 3 elements | 84.6 | 85.4 | 0.991× |
| Array method: tobytes | 1,024 elements | 215.9 | 207.9 | 1.038× |
| Array method: tolist.rows | 1,024 × 3 float64 | 72,168.5 | 65,755.9 | 1.098× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,005.1 | 58,536.4 | 1.111× |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.8 | 129.4 | 1.111× |
| Arguments: asarray copy | 512 × 3, float64 | 136.9 | 123.1 | 1.112× |
| Array method: tolist | 3 elements | 127.7 | 113.9 | 1.121× |
| Arguments: asarray copy | 8 × 3, float64 | 124.7 | 110.2 | 1.132× |
| Array method: tolist | 1,024 elements | 14,007.8 | 12,140.9 | 1.154× |
| Array protocol: reversed | 3 int64 elements | 286.9 | 244.9 | 1.171× |
| Array method: tolist.rows | 3 × 3 float64 | 192.5 | 159.5 | 1.207× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,914.8 | 53,485.5 | 1.214× |
| Array method: tobytes | 3 elements | 106.9 | 87.7 | 1.219× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,651.1 | 44,958.3 | 1.305× |
| float64 | scalar 3 | 132.2 | 91.6 | 1.443× |
| float64 | scalar 1,024 | 132.5 | 91.2 | 1.453× |
| iterable | 3 elements | 129.3 | 83.2 | 1.554× |
| iterable | 1,024 elements | 128.8 | 82.8 | 1.556× |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,379.4 | 796.9 | 1.731× |
| Arguments: asarray dtype | 512 × 3, float64 | 1,254.1 | 720.6 | 1.740× |
| size | 1,024 elements | 217.9 | 119.9 | 1.817× |
| size | 3 elements | 219.2 | 119.2 | 1.839× |
| Array method: tolistoftuples | 3 × 3 float64 | 415.6 | 223.9 | 1.856× |
| Arguments: empty like shape | 8 × 3, float64 | 379.6 | 203.6 | 1.864× |
| frombuffer.writable | 1,024 elements | 255.5 | 136.0 | 1.879× |
| frombuffer.writable | 3 elements | 247.5 | 130.4 | 1.898× |
| Arguments: tobytes order | 512 × 3, float64 | 902.0 | 471.2 | 1.914× |
| Arguments: empty like shape | 512 × 3, float64 | 422.8 | 213.6 | 1.979× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,343.9 | 5,729.2 | 1.107× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,291.1 | 2,860.0 | 1.151× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,114.1 | 8,657.8 | 1.168× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,560.3 | 8,154.0 | 1.172× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,940.7 | 7,901.3 | 1.258× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,347.2 | 5,616.1 | 1.308× |
| isfinite | 1,024 elements | 617.6 | 427.0 | 1.446× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,237.1 | 3,976.2 | 1.569× |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,272.5 | 3,235.4 | 1.630× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,468.5 | 4,389.3 | 1.702× |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,190.7 | 19,369.5 | 1.765× |
| not equal | 1,024 elements | 558.2 | 311.0 | 1.795× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,515.4 | 5,298.6 | 1.796× |
| isclose | 128 × 128, strided float64, broadcast column | 69,125.6 | 37,951.9 | 1.821× |
| isinf | 1,024 elements | 611.3 | 331.3 | 1.845× |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,589.4 | 12,762.4 | 1.848× |
| isclose | 128 × 128, strided int64, broadcast column | 74,232.2 | 39,999.0 | 1.856× |
| allclose | 128 × 128, strided float64, broadcast column | 71,540.8 | 38,308.3 | 1.868× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,582.5 | 1,869.9 | 1.916× |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,074.2 | 11,517.8 | 1.917× |
| signbit | 1,024 elements | 564.1 | 288.9 | 1.953× |
| equal | 1,024 elements | 566.9 | 286.7 | 1.977× |
| less equal | 1,024 elements | 566.1 | 283.1 | 2.000× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 1,540.5 | 1,211.5 | 1.272× |
| Output reuse: floor | 512 × 3, float64 | 691.7 | 535.7 | 1.291× |
| Output reuse: ceil | 512 × 3, float64 | 700.1 | 537.2 | 1.303× |
| Output reuse: negative | 512 × 3, float64 | 669.9 | 476.1 | 1.407× |
| Output reuse: square | 8 × 3, float64 | 327.8 | 232.3 | 1.411× |
| Output reuse: trunc | 8 × 3, float64 | 330.2 | 233.4 | 1.415× |
| Output reuse: divide | 512 × 3, float64 | 1,419.3 | 989.3 | 1.435× |
| Output reuse: isinf | 512 × 3, float64 | 606.9 | 407.9 | 1.488× |
| Output reuse: subtract | 512 × 3, float64 | 955.1 | 610.6 | 1.564× |
| Output reuse: divmod | 8 × 3, float64 | 1,281.8 | 813.7 | 1.575× |
| Output reuse: floor divide | 8 × 3, float64 | 783.8 | 491.2 | 1.596× |
| Output reuse: multiply | 512 × 3, float64 | 990.4 | 612.2 | 1.618× |
| Output reuse: isfinite | 512 × 3, float64 | 627.7 | 385.2 | 1.630× |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 21,633.6 | 13,178.2 | 1.642× |
| Output reuse: trunc | 512 × 3, float64 | 697.8 | 415.8 | 1.678× |
| Output reuse: abs | 512 × 3, float64 | 706.4 | 412.5 | 1.712× |
| Output reuse: remainder | 8 × 3, float64 | 759.0 | 428.9 | 1.770× |
| Output reuse: right shift | 512 × 3, int64 | 1,127.7 | 630.4 | 1.789× |
| Output reuse: rint | 512 × 3, float64 | 685.8 | 364.9 | 1.879× |
| Output reuse: add | 512 × 3, float64 | 974.7 | 518.5 | 1.880× |
| Output reuse: signbit | 512 × 3, float64 | 543.5 | 288.1 | 1.886× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.6 | 720.8 | 1.731× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.8 | 723.9 | 1.762× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 678.1 | 1.781× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.1 | 1,985.9 | 1.788× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.9 | 678.3 | 1.803× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.3 | 678.3 | 1.818× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,632.9 | 1,992.1 | 1.824× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.2 | 677.2 | 1.839× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.8 | 724.0 | 1.842× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.7 | 726.3 | 1.846× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,664.4 | 1,950.2 | 1.879× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,671.1 | 1,948.3 | 1.884× |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 684.3 | 1.890× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.7 | 685.2 | 1.910× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.2 | 682.5 | 1.912× |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.7 | 682.5 | 1.916× |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,845.4 | 2,005.3 | 1.918× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,862.3 | 1,985.4 | 1.945× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,894.9 | 2,002.1 | 1.945× |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,895.2 | 1,985.9 | 1.961× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Order queries: argmin | 256 × 128 float64, reversed | 22,187.4 | 23,323.2 | 0.951× |
| sort | 256 × 64, finite float64, strided axis 0 | 463,172.3 | 341,063.2 | 1.358× |
| sort | 16 × 64, bool, strided axis 0 | 12,790.6 | 9,204.8 | 1.390× |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,558.5 | 63,395.5 | 1.428× |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,600.2 | 3,115.9 | 1.476× |
| argsort | 256 × 64, finite float64, strided axis 0 | 497,976.2 | 332,394.5 | 1.498× |
| argsort | 16 × 64, bool, strided axis 0 | 14,001.6 | 8,609.1 | 1.626× |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,027.8 | 5,109.3 | 1.767× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,065.7 | 6,697.0 | 1.802× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 430,855.2 | 227,300.8 | 1.896× |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,777.7 | 1,457.1 | 1.906× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 468,572.7 | 235,192.0 | 1.992× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 1,024 elements | 238.2 | 210.8 | 1.130× |
| Array method: transpose | 3 elements | 244.5 | 211.4 | 1.157× |
| Array method: reshape | 1,024 elements | 208.2 | 176.9 | 1.177× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,155.4 | 1,761.5 | 1.224× |
| Array method: reshape | 3 elements | 209.1 | 157.7 | 1.326× |
| Array method: ravel | 3 elements | 137.7 | 98.7 | 1.395× |
| Array method: ravel | 1,024 elements | 137.6 | 98.6 | 1.396× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,418.3 | 1,400.6 | 1.727× |
| Arguments: concatenate dtype | 8 × 3, float64 | 829.3 | 473.3 | 1.752× |
| Arguments: stack dtype | 512 × 3, float64 | 3,744.9 | 1,927.2 | 1.943× |
| concatenate | 1,024 elements | 1,119.6 | 574.2 | 1.950× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,812.7 | 36,457.2 | 1.092× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,183.2 | 11,106.2 | 1.277× |
| vector norm: ord=3, axis=0 | 512 elements | 12,478.8 | 9,620.8 | 1.297× |
| vector norm: ord=-2, axis=0 | 512 elements | 12,554.4 | 9,515.9 | 1.319× |
| normalize | 1,024 elements | 2,628.4 | 1,708.5 | 1.538× |
| Array method: min | 1,024 elements | 715.2 | 436.5 | 1.638× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,248.0 | 88,454.7 | 1.778× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,705.4 | 59,953.9 | 1.780× |
| Array method: max | 1,024 elements | 714.3 | 393.2 | 1.817× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,686.3 | 11,380.0 | 1.818× |
| vector norm: ord=2, axis=0 | 512 elements | 2,208.0 | 1,156.8 | 1.909× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,799.7 | 3,170.6 | 1.514× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,894.7 | 3,135.4 | 1.561× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,241.0 | 1,734.2 | 1.869× |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,895.9 | 1,534.4 | 1.887× |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,888.2 | 1,522.1 | 1.898× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,166.2 | 613.3 | 1.902× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.1 | 1,692.3 | 1.921× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,602.4 | 816.2 | 1.963× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,136.6 | 578.6 | 1.964× |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,053.8 | 534.6 | 1.971× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 120.6 | 1.159× |
| Arguments: array copy | 8 × 3, float64 | 128.3 | 110.3 | 1.163× |
| Array method: all | 1,024 elements | 1,344.1 | 848.5 | 1.584× |
| zeros | 1,024 elements | 291.4 | 179.1 | 1.627× |
| zeros | 3 elements | 168.8 | 93.1 | 1.813× |
| random.rand | 1,024 elements | 6,262.6 | 3,389.8 | 1.847× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,824.5 | 2,135.4 | 1.791× |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,903.1 | 55,276.8 | 1.825× |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,872.2 | 6,408.2 | 1.853× |
