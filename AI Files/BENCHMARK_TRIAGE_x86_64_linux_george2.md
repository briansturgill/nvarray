# Benchmark triage below 2.0× NumPy

235 cases to review out of 364 below the cutoff. The performance triage ignore list covers 129.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 49 | 1.160× |
| Other elementwise and scalar operations | 35 | 0.600× |
| Conversion and array protocol | 29 | 0.942× |
| Predicates and comparisons | 25 | 0.864× |
| Reusable output | 24 | 1.039× |
| Broadcast elementwise | 17 | 1.637× |
| Sorting, search and interpolation | 16 | 0.637× |
| Assembly and shape | 12 | 1.095× |
| Reductions and linear algebra | 10 | 0.598× |
| Reversed-row elementwise | 7 | 1.528× |
| Creation and copy | 6 | 1.141× |
| Indexing and assignment | 5 | 0.873× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: divide | 128 × 256, float64, transposed | 17,811.0 | 15,360.4 | 1.160× |
| Column-major output: multiply | 16 × 8, float64, transposed | 566.5 | 430.7 | 1.315× |
| Column-major output: add | 16 × 8, float64, transposed | 518.2 | 382.7 | 1.354× |
| Column-major output: subtract | 16 × 8, float64, transposed | 615.8 | 453.7 | 1.357× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 551.5 | 406.0 | 1.358× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 21,707.0 | 15,319.6 | 1.417× |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,959.2 | 12,672.5 | 1.496× |
| Column-major output: greater | 128 × 256, float64, transposed | 9,115.4 | 5,849.5 | 1.558× |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,155.0 | 5,862.4 | 1.562× |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,072.3 | 5,799.7 | 1.564× |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,180.7 | 5,822.9 | 1.577× |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,340.0 | 5,917.4 | 1.578× |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,155.0 | 5,791.3 | 1.581× |
| Output reuse: less | 128 × 256, float64, column-major input and output | 9,136.3 | 5,750.9 | 1.589× |
| Column-major output: equal | 128 × 256, float64, transposed | 9,303.8 | 5,851.4 | 1.590× |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,103.2 | 5,691.9 | 1.599× |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,227.5 | 5,768.6 | 1.600× |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,255.3 | 5,726.7 | 1.616× |
| Column-major output: less | 128 × 256, float64, transposed | 9,443.8 | 5,809.1 | 1.626× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 21,303.3 | 13,068.2 | 1.630× |
| Column-major output: floor | 128 × 256, float64, transposed | 11,027.5 | 6,617.2 | 1.666× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 11,272.2 | 6,732.9 | 1.674× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 14,036.0 | 7,914.9 | 1.773× |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,429.0 | 5,864.6 | 1.778× |
| Column-major output: add | 128 × 256, int64, transposed | 14,050.7 | 7,880.0 | 1.783× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 570.8 | 316.9 | 1.801× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 14,115.5 | 7,830.4 | 1.803× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,135.5 | 7,833.6 | 1.804× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,387.9 | 5,724.1 | 1.815× |
| Column-major output: negative | 128 × 256, float64, transposed | 10,037.3 | 5,496.1 | 1.826× |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,280.3 | 20,381.8 | 1.829× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 558.6 | 304.5 | 1.835× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 13,514.2 | 7,321.2 | 1.846× |
| Column-major output: add | 16 × 8, int64, transposed | 553.9 | 299.7 | 1.848× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 631.3 | 339.2 | 1.861× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 13,531.6 | 7,246.0 | 1.867× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,828.2 | 5,261.2 | 1.868× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 13,578.5 | 7,240.6 | 1.875× |
| Column-major output: invert | 128 × 256, int64, transposed | 10,105.6 | 5,366.0 | 1.883× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 13,719.2 | 7,266.5 | 1.888× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 525.0 | 272.4 | 1.927× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,231.1 | 13,085.2 | 1.928× |
| Column-major output: divide | 16 × 8, float64, transposed | 701.8 | 362.2 | 1.937× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 25,256.6 | 12,950.8 | 1.950× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 512.7 | 261.1 | 1.963× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 682.1 | 347.0 | 1.966× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 516.0 | 259.6 | 1.987× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 517.4 | 260.2 | 1.988× |
| Column-major output: square | 16 × 8, float64, transposed | 538.1 | 269.5 | 1.997× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,022.5 | 23,370.2 | 0.600× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,646.4 | 159,754.0 | 0.668× |
| divmod | 1,024 elements | 10,214.2 | 8,995.9 | 1.135× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,724.1 | 2,383.3 | 1.143× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,120.9 | 2,469.2 | 1.264× |
| square | 3 elements | 383.4 | 283.6 | 1.352× |
| sqrt | 1,024 elements | 1,169.8 | 857.0 | 1.365× |
| floor | 1,024 elements | 603.1 | 427.4 | 1.411× |
| ceil | 1,024 elements | 604.7 | 418.9 | 1.444× |
| subtract | 1,024 elements | 776.6 | 535.9 | 1.449× |
| integer operator.subtract | 1,024 elements, int64 | 720.2 | 486.3 | 1.481× |
| sqrt out | 512 elements | 783.5 | 519.5 | 1.508× |
| true divide | 1,024 elements | 959.4 | 619.4 | 1.549× |
| divide | 1,024 elements | 961.5 | 619.0 | 1.553× |
| abs | 1,024 elements | 606.8 | 383.2 | 1.584× |
| absolute | 1,024 elements | 606.7 | 382.0 | 1.588× |
| integer operator.true divide | 1,024 elements, int64 | 2,440.4 | 1,532.8 | 1.592× |
| integer negative | 1,024 elements, int64 | 544.8 | 329.6 | 1.653× |
| Arguments: round decimals | 8 × 3, float64 | 2,129.5 | 1,248.5 | 1.706× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,801.2 | 90,286.3 | 1.726× |
| add | 3 elements | 374.2 | 216.7 | 1.727× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,382.1 | 11,693.4 | 1.743× |
| integer subtract | 1,024 elements, int64 | 644.1 | 365.1 | 1.765× |
| in-place floor divide | 1,024 elements | 2,048.5 | 1,146.2 | 1.787× |
| integer operator.negative | 1,024 elements, int64 | 573.3 | 318.4 | 1.801× |
| subtract | 3 elements | 372.8 | 206.2 | 1.808× |
| multiply | 3 elements | 373.9 | 203.2 | 1.841× |
| integer divide | 1,024 elements, int64 | 2,886.6 | 1,560.1 | 1.850× |
| integer true divide | 1,024 elements, int64 | 2,896.9 | 1,559.8 | 1.857× |
| negative | 1,024 elements | 579.8 | 304.1 | 1.906× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,288.5 | 1,181.8 | 1.937× |
| where | 1,024 elements | 1,744.8 | 897.9 | 1.943× |
| integer maximum | 1,024 elements, int64 | 705.9 | 358.9 | 1.967× |
| 3D vector addition | pre-existing rows | 406.8 | 204.5 | 1.989× |
| 2D vector addition | pre-existing rows | 405.9 | 203.7 | 1.992× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 83.2 | 88.3 | 0.942× |
| asarray | 3 elements | 82.5 | 87.4 | 0.943× |
| ascontiguousarray | 1,024 elements | 83.2 | 86.8 | 0.959× |
| ascontiguousarray | 3 elements | 83.4 | 86.3 | 0.966× |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,481.6 | 66,215.8 | 1.049× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,102.7 | 59,518.7 | 1.060× |
| Array method: tolist | 1,024 elements | 13,895.4 | 12,865.8 | 1.080× |
| Array method: tobytes | 1,024 elements | 218.1 | 200.8 | 1.086× |
| Array method: tolist | 3 elements | 126.0 | 113.2 | 1.113× |
| Arguments: asarray copy | 512 × 3, float64 | 137.9 | 123.2 | 1.118× |
| Arguments: asarray copy | 8 × 3, float64 | 124.8 | 111.2 | 1.122× |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.6 | 124.0 | 1.125× |
| Array protocol: reversed | 3 int64 elements | 286.3 | 248.8 | 1.151× |
| Array method: tolist.rows | 3 × 3 float64 | 175.4 | 150.9 | 1.162× |
| Array method: tobytes | 3 elements | 107.6 | 89.2 | 1.206× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,383.2 | 45,697.9 | 1.278× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,900.2 | 50,256.3 | 1.291× |
| float64 | scalar 1,024 | 132.1 | 91.5 | 1.445× |
| float64 | scalar 3 | 132.1 | 91.3 | 1.446× |
| iterable | 1,024 elements | 129.3 | 83.5 | 1.549× |
| iterable | 3 elements | 130.2 | 83.8 | 1.554× |
| size | 1,024 elements | 221.9 | 122.4 | 1.812× |
| size | 3 elements | 222.9 | 122.0 | 1.827× |
| Arguments: empty like shape | 8 × 3, float64 | 383.9 | 208.1 | 1.845× |
| frombuffer.writable | 3 elements | 244.3 | 131.9 | 1.853× |
| Arguments: asarray dtype | 512 × 3, float64 | 1,284.7 | 692.5 | 1.855× |
| frombuffer.writable | 1,024 elements | 247.9 | 131.9 | 1.878× |
| Arguments: tobytes order | 512 × 3, float64 | 966.0 | 500.5 | 1.930× |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,413.7 | 719.1 | 1.966× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,101.6 | 11,689.2 | 0.864× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,514.4 | 9,808.5 | 0.970× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,203.8 | 2,887.8 | 1.109× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,258.6 | 5,598.7 | 1.118× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,064.0 | 8,515.2 | 1.182× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,552.1 | 8,034.0 | 1.189× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,333.4 | 5,543.2 | 1.323× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,507.2 | 2,372.5 | 1.478× |
| isfinite | 1,024 elements | 617.3 | 413.8 | 1.492× |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,034.2 | 3,239.6 | 1.554× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,241.6 | 3,822.8 | 1.633× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,132.3 | 4,344.4 | 1.642× |
| isclose | 128 × 128, strided int64, broadcast column | 72,157.3 | 43,087.8 | 1.675× |
| greater equal | 1,024 elements | 541.1 | 313.0 | 1.728× |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,482.8 | 19,203.2 | 1.744× |
| greater | 1,024 elements | 563.7 | 313.7 | 1.797× |
| less | 1,024 elements | 573.9 | 313.4 | 1.831× |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,288.0 | 12,683.0 | 1.836× |
| not equal | 1,024 elements | 536.8 | 287.1 | 1.869× |
| isinf | 1,024 elements | 606.2 | 323.6 | 1.873× |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,525.2 | 11,434.0 | 1.883× |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,286.0 | 673.7 | 1.909× |
| signbit | 1,024 elements | 557.8 | 291.0 | 1.916× |
| equal | 1,024 elements | 555.0 | 284.4 | 1.952× |
| less equal | 1,024 elements | 558.6 | 282.6 | 1.977× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: clip | 512 × 3, float64 | 2,378.6 | 2,289.1 | 1.039× |
| Output reuse: sqrt | 512 × 3, float64 | 1,541.7 | 1,212.2 | 1.272× |
| Output reuse: floor | 512 × 3, float64 | 696.8 | 539.2 | 1.292× |
| Output reuse: ceil | 512 × 3, float64 | 697.3 | 533.4 | 1.307× |
| Output reuse: divide | 512 × 3, float64 | 1,350.3 | 990.1 | 1.364× |
| Output reuse: trunc | 8 × 3, float64 | 330.5 | 236.9 | 1.395× |
| Output reuse: square | 8 × 3, float64 | 327.6 | 233.7 | 1.402× |
| Output reuse: abs | 512 × 3, float64 | 712.4 | 477.9 | 1.491× |
| Output reuse: floor divide | 8 × 3, float64 | 740.8 | 494.2 | 1.499× |
| Output reuse: divmod | 8 × 3, float64 | 1,253.2 | 829.6 | 1.511× |
| Output reuse: isinf | 512 × 3, float64 | 612.2 | 387.6 | 1.580× |
| Output reuse: negative | 512 × 3, float64 | 664.9 | 414.0 | 1.606× |
| Output reuse: isfinite | 512 × 3, float64 | 629.8 | 387.8 | 1.624× |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,352.4 | 38,148.7 | 1.634× |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 21,375.0 | 12,973.4 | 1.648× |
| Output reuse: remainder | 8 × 3, float64 | 720.6 | 429.6 | 1.678× |
| Output reuse: add | 512 × 3, float64 | 913.2 | 514.9 | 1.774× |
| Output reuse: right shift | 512 × 3, int64 | 1,129.8 | 630.5 | 1.792× |
| Output reuse: subtract | 512 × 3, float64 | 912.8 | 507.2 | 1.800× |
| Output reuse: multiply | 512 × 3, float64 | 914.4 | 506.6 | 1.805× |
| Output reuse: trunc | 512 × 3, float64 | 696.0 | 377.4 | 1.844× |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,194.3 | 40,950.5 | 1.861× |
| Output reuse: rint | 512 × 3, float64 | 685.6 | 367.1 | 1.868× |
| Output reuse: signbit | 512 × 3, float64 | 544.3 | 290.4 | 1.874× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,052.2 | 1,864.8 | 1.637× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.4 | 698.8 | 1.775× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.8 | 732.8 | 1.791× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.5 | 695.1 | 1.795× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.3 | 728.8 | 1.825× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 695.5 | 1.827× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,581.8 | 1,956.8 | 1.830× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,587.4 | 1,957.0 | 1.833× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.0 | 696.7 | 1.837× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.9 | 737.8 | 1.870× |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.3 | 694.0 | 1.878× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.7 | 729.2 | 1.884× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.3 | 693.8 | 1.891× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.7 | 692.9 | 1.916× |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.2 | 693.0 | 1.936× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,860.7 | 1,992.8 | 1.937× |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,881.2 | 1,992.9 | 1.948× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,911.4 | 12,426.2 | 0.637× |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,983.6 | 10,049.6 | 0.695× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,930.8 | 15,538.0 | 0.768× |
| sort | 16 × 64, finite float64, strided axis 0 | 8,502.7 | 10,603.9 | 0.802× |
| Order queries: argmin | 256 × 128 float64, reversed | 21,873.0 | 19,582.8 | 1.117× |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,456.2 | 3,268.9 | 1.363× |
| sort | 256 × 64, finite float64, strided axis 0 | 465,392.3 | 338,863.5 | 1.373× |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,582.5 | 348,546.9 | 1.433× |
| sort | 16 × 64, bool, strided axis 0 | 12,903.4 | 8,874.1 | 1.454× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,447.3 | 4,703.4 | 1.583× |
| argsort | 16 × 64, bool, strided axis 0 | 13,724.0 | 8,514.1 | 1.612× |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,896.5 | 5,067.8 | 1.755× |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,142.6 | 50,158.4 | 1.797× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 433,052.6 | 227,237.0 | 1.906× |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,048.1 | 3,664.2 | 1.924× |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,401.3 | 3,757.6 | 1.970× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 241.1 | 220.2 | 1.095× |
| Array method: transpose | 1,024 elements | 236.4 | 211.4 | 1.118× |
| Array method: reshape | 1,024 elements | 208.6 | 178.8 | 1.167× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,283.7 | 1,793.0 | 1.274× |
| Array method: reshape | 3 elements | 216.9 | 157.6 | 1.377× |
| Array method: ravel | 1,024 elements | 141.1 | 101.2 | 1.395× |
| Array method: ravel | 3 elements | 140.3 | 100.3 | 1.399× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,320.5 | 1,439.4 | 1.612× |
| Arguments: concatenate dtype | 8 × 3, float64 | 840.4 | 483.7 | 1.737× |
| column stack | 1,024 elements | 2,610.4 | 1,442.9 | 1.809× |
| concatenate | 1,024 elements | 1,048.8 | 555.8 | 1.887× |
| squeeze | 1 × 16 × 64 | 296.1 | 148.4 | 1.995× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,094.4 | 23,559.3 | 0.598× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,800.3 | 159,873.5 | 0.668× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,302.8 | 36,520.6 | 1.076× |
| vector norm: ord=-2, axis=0 | 512 elements | 12,642.0 | 9,603.9 | 1.316× |
| vector norm: ord=3, axis=0 | 512 elements | 12,595.9 | 9,488.7 | 1.327× |
| normalize | 1,024 elements | 2,757.1 | 1,715.4 | 1.607× |
| Array method: min | 1,024 elements | 727.2 | 434.6 | 1.673× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,687.0 | 89,690.8 | 1.758× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,622.6 | 11,587.0 | 1.780× |
| Array method: max | 1,024 elements | 723.0 | 394.1 | 1.835× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,860.2 | 3,180.3 | 1.528× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,834.8 | 3,145.1 | 1.537× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,221.2 | 1,732.9 | 1.859× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,263.9 | 1,701.0 | 1.919× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,210.7 | 622.7 | 1.944× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,160.1 | 587.4 | 1.975× |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,862.0 | 1,447.2 | 1.978× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 139.5 | 122.2 | 1.141× |
| Arguments: array copy | 8 × 3, float64 | 129.8 | 109.3 | 1.187× |
| Array method: all | 1,024 elements | 1,359.8 | 998.0 | 1.363× |
| zeros | 1,024 elements | 316.8 | 186.2 | 1.701× |
| random.rand | 1,024 elements | 6,228.4 | 3,643.9 | 1.709× |
| zeros | 3 elements | 169.2 | 96.2 | 1.760× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,781.0 | 26,086.8 | 0.873× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,685.4 | 2,189.8 | 1.683× |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,555.4 | 55,243.1 | 1.838× |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,677.8 | 6,323.9 | 1.847× |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,272.9 | 1,761.5 | 1.858× |
