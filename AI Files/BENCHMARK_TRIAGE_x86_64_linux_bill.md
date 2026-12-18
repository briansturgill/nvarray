# Benchmark triage below 2.0× NumPy

213 cases to review out of 349 below the cutoff. The performance triage ignore list covers 136.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 54 | 0.983× |
| Column-major elementwise | 34 | 1.159× |
| Conversion and array protocol | 30 | 0.970× |
| Reusable output | 20 | 1.357× |
| Predicates and comparisons | 13 | 1.266× |
| Assembly and shape | 12 | 1.076× |
| Broadcast elementwise | 9 | 1.702× |
| Creation and copy | 9 | 1.032× |
| Sorting, search and interpolation | 9 | 1.160× |
| Reductions and linear algebra | 8 | 1.154× |
| Reversed-row elementwise | 8 | 1.881× |
| Indexing and assignment | 7 | 1.701× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| divmod | 1,024 elements | 9,486.7 | 9,651.1 | 0.983× |
| square | 3 elements | 410.0 | 322.5 | 1.271× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,955.9 | 2,219.8 | 1.332× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,861.0 | 2,118.5 | 1.350× |
| sqrt | 1,024 elements | 1,148.8 | 805.8 | 1.426× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,977.3 | 11,112.9 | 1.438× |
| ceil | 1,024 elements | 703.6 | 483.8 | 1.454× |
| multiply | 3 elements | 407.7 | 277.0 | 1.472× |
| floor | 1,024 elements | 708.9 | 480.5 | 1.475× |
| add | 3 elements | 414.6 | 280.1 | 1.480× |
| subtract | 3 elements | 412.8 | 277.7 | 1.486× |
| subtract | 1,024 elements | 819.9 | 535.5 | 1.531× |
| integer true divide | 1,024 elements, int64 | 2,576.2 | 1,626.6 | 1.584× |
| true divide | 1,024 elements | 976.9 | 616.0 | 1.586× |
| 2D vector addition | pre-existing rows | 442.8 | 279.2 | 1.586× |
| hypot | 1,024 elements | 10,024.2 | 6,297.6 | 1.592× |
| integer divide | 1,024 elements, int64 | 2,600.3 | 1,626.6 | 1.599× |
| sqrt out | 512 elements | 865.1 | 530.0 | 1.632× |
| integer operator.true divide | 1,024 elements, int64 | 2,601.4 | 1,591.9 | 1.634× |
| 3D vector addition | pre-existing rows | 441.8 | 269.4 | 1.640× |
| divide | 1,024 elements | 1,000.8 | 608.6 | 1.644× |
| integer operator.negative | 1,024 elements, int64 | 619.8 | 375.0 | 1.653× |
| 3D vector component-wise multiplication | pre-existing rows | 439.1 | 265.6 | 1.653× |
| 2D vector component-wise multiplication | pre-existing rows | 438.8 | 263.5 | 1.665× |
| integer negative | 1,024 elements, int64 | 635.0 | 378.8 | 1.676× |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.692× |
| 2D vector subtraction | pre-existing rows | 436.4 | 257.1 | 1.697× |
| 3D vector subtraction | pre-existing rows | 443.0 | 260.5 | 1.701× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.733× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,595.3 | 91,090.7 | 1.741× |
| integer mod | 3 elements, int64 | 424.8 | 243.2 | 1.747× |
| integer remainder | 3 elements, int64 | 431.2 | 244.2 | 1.766× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,891.3 | 11,818.7 | 1.768× |
| integer floor divide | 3 elements, int64 | 428.8 | 236.2 | 1.815× |
| Arguments: round decimals | 8 × 3, float64 | 2,917.6 | 1,605.8 | 1.817× |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 830.0 | 1.819× |
| negative | 1,024 elements | 677.6 | 369.9 | 1.832× |
| integer operator.add | 1,024 elements, int64 | 800.7 | 429.4 | 1.865× |
| Arguments: fmax zero out | 512 × 3, float64 | 1,625.0 | 870.0 | 1.868× |
| floor divide | 1,024 elements | 8,788.0 | 4,690.6 | 1.874× |
| integer operator.subtract | 1,024 elements, int64 | 804.4 | 428.4 | 1.878× |
| radians | 3 elements | 387.8 | 204.8 | 1.894× |
| integer abs | 1,024 elements, int64 | 697.4 | 367.3 | 1.899× |
| degrees | 3 elements | 394.0 | 206.2 | 1.911× |
| deg2rad | 3 elements | 393.9 | 206.0 | 1.912× |
| fmin | 1,024 elements | 981.8 | 512.3 | 1.916× |
| 2D vector component-wise division | pre-existing rows | 412.3 | 213.9 | 1.928× |
| integer absolute | 1,024 elements, int64 | 704.9 | 365.7 | 1.928× |
| 3D vector component-wise division | pre-existing rows | 420.6 | 217.8 | 1.931× |
| where(condition): 1d | 8 elements | 465.0 | 240.1 | 1.937× |
| rad2deg | 3 elements | 399.5 | 205.4 | 1.945× |
| integer subtract | 1,024 elements, int64 | 722.0 | 368.1 | 1.961× |
| integer add | 1,024 elements, int64 | 714.4 | 364.2 | 1.962× |
| integer operator.absolute | 1,024 elements, int64 | 709.7 | 359.5 | 1.974× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: subtract | 16 × 8, float64, transposed | 598.5 | 516.3 | 1.159× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 639.8 | 490.3 | 1.305× |
| Column-major output: multiply | 16 × 8, float64, transposed | 536.8 | 409.5 | 1.311× |
| Column-major output: add | 16 × 8, float64, transposed | 596.8 | 433.0 | 1.378× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 652.3 | 377.0 | 1.730× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 625.0 | 356.3 | 1.754× |
| Column-major output: divide | 16 × 8, float64, transposed | 563.8 | 321.3 | 1.755× |
| Column-major output: floor | 16 × 8, float64, transposed | 565.8 | 312.0 | 1.813× |
| Column-major output: less | 16 × 8, float64, transposed | 580.0 | 318.8 | 1.819× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 586.8 | 322.3 | 1.821× |
| Column-major output: less equal | 16 × 8, float64, transposed | 581.3 | 317.5 | 1.831× |
| Column-major output: not equal | 16 × 8, float64, transposed | 580.0 | 316.3 | 1.834× |
| Column-major output: add | 16 × 8, int64, transposed | 592.5 | 323.0 | 1.834× |
| Column-major output: negative | 16 × 8, float64, transposed | 560.0 | 304.0 | 1.842× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 548.8 | 294.5 | 1.863× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 568.0 | 304.0 | 1.868× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 560.0 | 298.5 | 1.876× |
| Column-major output: square | 16 × 8, float64, transposed | 511.5 | 272.3 | 1.878× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 588.8 | 313.3 | 1.879× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 557.8 | 296.3 | 1.883× |
| Column-major output: absolute | 16 × 8, float64, transposed | 532.8 | 282.0 | 1.889× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 581.0 | 305.3 | 1.903× |
| Column-major output: equal | 16 × 8, float64, transposed | 602.8 | 314.5 | 1.917× |
| Column-major output: logical and | 128 × 256, float64, transposed | 36,045.7 | 18,727.4 | 1.925× |
| Column-major output: greater | 16 × 8, float64, transposed | 608.3 | 315.5 | 1.928× |
| Column-major output: invert | 16 × 8, int64, transposed | 548.8 | 284.5 | 1.929× |
| Column-major output: logical not | 16 × 8, float64, transposed | 622.3 | 321.8 | 1.934× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 597.3 | 308.8 | 1.934× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 557.0 | 287.0 | 1.941× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 558.8 | 285.8 | 1.955× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 530.8 | 270.8 | 1.960× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 582.8 | 295.8 | 1.970× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 621.8 | 314.3 | 1.978× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 605.5 | 303.3 | 1.996× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 112.0 | 115.5 | 0.970× |
| ascontiguousarray | 1,024 elements | 111.8 | 115.0 | 0.972× |
| asarray | 3 elements | 111.8 | 114.5 | 0.976× |
| ascontiguousarray | 3 elements | 112.3 | 114.5 | 0.981× |
| Arguments: asarray copy | 8 × 3, float64 | 177.5 | 176.0 | 1.009× |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,934.0 | 136,923.0 | 1.022× |
| Array method: tolist | 1,024 elements | 25,782.9 | 24,930.4 | 1.034× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 121,451.5 | 115,960.6 | 1.047× |
| Array method: tolist | 3 elements | 213.5 | 203.2 | 1.051× |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 190.0 | 1.053× |
| Array method: tobytes | 1,024 elements | 281.1 | 261.1 | 1.077× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,424.0 | 80,262.3 | 1.139× |
| Array method: tobytes | 3 elements | 158.9 | 139.4 | 1.140× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 115,246.1 | 100,219.4 | 1.150× |
| Array method: tolist.rows | 3 × 3 float64 | 365.5 | 315.0 | 1.160× |
| Array protocol: reversed | 3 int64 elements | 449.9 | 386.8 | 1.163× |
| Array method: tolist.rows.int | 3 × 3 int64 | 260.8 | 203.5 | 1.282× |
| float64 | scalar 1,024 | 210.5 | 143.0 | 1.472× |
| float64 | scalar 3 | 219.0 | 139.5 | 1.570× |
| Arguments: asarray dtype | 512 × 3, float64 | 1,320.0 | 820.0 | 1.610× |
| iterable | 1,024 elements | 183.8 | 113.3 | 1.622× |
| iterable | 3 elements | 183.5 | 111.5 | 1.646× |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 890.1 | 1.674× |
| Arguments: tobytes order | 512 × 3, float64 | 1,040.0 | 620.1 | 1.677× |
| frombuffer.writable | 1,024 elements | 317.0 | 183.5 | 1.728× |
| Arguments: empty like shape | 512 × 3, float64 | 535.1 | 300.1 | 1.783× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 583.0 | 323.5 | 1.802× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 320.0 | 1.812× |
| frombuffer.writable | 3 elements | 321.3 | 170.8 | 1.881× |
| Arguments: empty like shape | 8 × 3, float64 | 526.5 | 279.5 | 1.884× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: floor | 512 × 3, float64 | 793.0 | 584.5 | 1.357× |
| Output reuse: ceil | 512 × 3, float64 | 793.8 | 582.3 | 1.363× |
| Output reuse: square | 8 × 3, float64 | 349.0 | 251.3 | 1.389× |
| Output reuse: sqrt | 512 × 3, float64 | 1,563.5 | 1,122.3 | 1.393× |
| Output reuse: trunc | 8 × 3, float64 | 371.5 | 266.5 | 1.394× |
| Output reuse: floor divide | 8 × 3, float64 | 702.3 | 472.8 | 1.485× |
| Output reuse: divide | 512 × 3, float64 | 1,404.3 | 934.0 | 1.504× |
| Output reuse: hypot | 512 × 3, float64 | 11,952.2 | 7,767.4 | 1.539× |
| Output reuse: divmod | 8 × 3, float64 | 1,359.0 | 840.0 | 1.618× |
| Output reuse: negative | 512 × 3, float64 | 728.3 | 421.5 | 1.728× |
| Output reuse: right shift | 512 × 3, int64 | 1,193.3 | 681.8 | 1.750× |
| Output reuse: remainder | 8 × 3, float64 | 698.0 | 395.5 | 1.765× |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 19,072.6 | 10,749.4 | 1.774× |
| Output reuse: abs | 512 × 3, float64 | 722.3 | 393.0 | 1.838× |
| Output reuse: add | 512 × 3, float64 | 948.8 | 515.5 | 1.841× |
| Output reuse: subtract | 512 × 3, float64 | 935.0 | 507.3 | 1.843× |
| Output reuse: multiply | 512 × 3, float64 | 954.5 | 509.8 | 1.872× |
| Output reuse: rint | 512 × 3, float64 | 721.3 | 363.3 | 1.985× |
| Output reuse: degrees | 8 × 3, float64 | 386.8 | 194.3 | 1.991× |
| Output reuse: signbit | 512 × 3, float64 | 591.0 | 296.8 | 1.991× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,761.7 | 7,709.4 | 1.266× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,851.0 | 2,919.9 | 1.319× |
| isfinite | 1,024 elements | 642.0 | 413.3 | 1.553× |
| less | 1,024 elements | 626.7 | 359.9 | 1.741× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,300.3 | 5,040.2 | 1.845× |
| less equal | 1,024 elements | 623.6 | 333.2 | 1.872× |
| isfinite | 3 elements | 403.8 | 214.8 | 1.880× |
| not equal | 1,024 elements | 631.3 | 330.9 | 1.908× |
| signbit | 1,024 elements | 606.0 | 314.8 | 1.925× |
| isinf | 1,024 elements | 637.3 | 331.0 | 1.925× |
| greater equal | 1,024 elements | 634.0 | 329.1 | 1.926× |
| greater | 1,024 elements | 649.0 | 333.4 | 1.947× |
| equal | 1,024 elements | 657.6 | 336.8 | 1.952× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 299.0 | 277.8 | 1.076× |
| Array method: transpose | 1,024 elements | 318.8 | 293.5 | 1.086× |
| Array method: reshape | 1,024 elements | 267.7 | 243.3 | 1.100× |
| Array method: ravel | 1,024 elements | 189.9 | 153.1 | 1.240× |
| Array method: ravel | 3 elements | 191.0 | 153.5 | 1.244× |
| Array method: reshape | 3 elements | 267.9 | 214.3 | 1.250× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,600.0 | 1,940.0 | 1.340× |
| Array method: flatten | 3 elements | 310.3 | 175.8 | 1.765× |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,057.8 | 567.3 | 1.865× |
| squeeze | 1 × 16 × 64 | 371.3 | 195.3 | 1.901× |
| concatenate | 1,024 elements | 1,300.0 | 673.3 | 1.931× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 905.0 | 457.0 | 1.980× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,503.2 | 2,058.6 | 1.702× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,270.8 | 1,920.3 | 1.703× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,475.4 | 1,964.5 | 1.769× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.7 | 735.2 | 1.879× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.1 | 750.0 | 1.883× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.7 | 735.2 | 1.913× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.4 | 743.8 | 1.931× |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.7 | 2,094.2 | 1.989× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,453.1 | 728.9 | 1.994× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 174.5 | 1.032× |
| Arguments: array copy | 512 × 3, float64 | 210.0 | 190.0 | 1.105× |
| zeros | 1,024 elements | 310.5 | 244.6 | 1.269× |
| zeros | 3 elements | 211.5 | 150.1 | 1.409× |
| random.rand | 1,024 elements | 6,448.4 | 4,010.6 | 1.608× |
| Array method: copy | 3 elements | 286.1 | 169.4 | 1.689× |
| empty like | 3 elements | 350.8 | 185.0 | 1.896× |
| random.uniform | 1,024 elements | 8,416.1 | 4,230.8 | 1.989× |
| Array method: all | 1,024 elements | 1,708.0 | 856.9 | 1.993× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Order queries: argmin | 256 × 128 float64, reversed | 21,016.8 | 18,120.5 | 1.160× |
| Arguments: bincount weights | 8 elements | 609.8 | 422.5 | 1.443× |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,461.6 | 2,896.0 | 1.541× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 416,241.1 | 255,502.6 | 1.629× |
| sort | 256 × 64, finite float64, strided axis 0 | 456,921.5 | 257,080.8 | 1.777× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,068.2 | 6,707.6 | 1.799× |
| argsort | 256 × 64, finite float64, strided axis 0 | 496,639.7 | 269,253.0 | 1.845× |
| interp | 128 × 128, strided float64 queries, 2 samples | 76,949.2 | 39,808.6 | 1.933× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 453,056.5 | 229,035.4 | 1.978× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| linalg.norm | 32 × 64, float64, ord=2.5 | 37,845.6 | 32,802.4 | 1.154× |
| vector norm: ord=3, axis=0 | 512 elements | 13,119.0 | 8,989.4 | 1.459× |
| vector norm: ord=-2, axis=0 | 512 elements | 13,073.7 | 8,870.6 | 1.474× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,853.3 | 10,440.7 | 1.518× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,402.0 | 90,087.4 | 1.758× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,949.3 | 11,682.9 | 1.793× |
| Array method: max | 1,024 elements | 916.3 | 494.0 | 1.855× |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,720.1 | 2,415.0 | 1.954× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,839.1 | 977.8 | 1.881× |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,175.0 | 615.2 | 1.910× |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,368.8 | 714.9 | 1.915× |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,155.1 | 596.1 | 1.938× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,187.9 | 1,612.9 | 1.977× |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,264.9 | 637.5 | 1.984× |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,072.3 | 1,544.2 | 1.990× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.5 | 1,725.8 | 1.994× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,409.8 | 2,004.3 | 1.701× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 4,380.6 | 2,525.3 | 1.735× |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 654.7 | 361.7 | 1.810× |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 27,956.7 | 15,098.7 | 1.852× |
| Overlapping slice assignment | 8 × 31, stepped int64 | 668.5 | 338.8 | 1.973× |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 648.8 | 328.1 | 1.977× |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 641.4 | 324.2 | 1.978× |
