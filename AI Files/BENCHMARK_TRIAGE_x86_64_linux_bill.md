# Benchmark triage below 2.0× NumPy

221 cases to review out of 359 below the cutoff. The performance triage ignore list covers 138.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 56 | 0.997× |
| Conversion and array protocol | 31 | 0.900× |
| Column-major elementwise | 30 | 1.284× |
| Reusable output | 19 | 1.298× |
| Predicates and comparisons | 16 | 1.273× |
| Sorting, search and interpolation | 16 | 0.808× |
| Assembly and shape | 13 | 1.059× |
| Broadcast elementwise | 13 | 1.755× |
| Creation and copy | 10 | 0.931× |
| Reductions and linear algebra | 9 | 1.109× |
| Indexing and assignment | 4 | 0.934× |
| Reversed-row elementwise | 4 | 1.841× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| divmod | 1,024 elements | 9,261.6 | 9,287.3 | 0.997× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,443.5 | 14,173.2 | 1.090× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,841.8 | 2,427.6 | 1.171× |
| square | 3 elements | 401.3 | 321.8 | 1.247× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,882.1 | 2,222.6 | 1.297× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 119,703.3 | 90,213.4 | 1.327× |
| sqrt | 1,024 elements | 1,090.8 | 789.4 | 1.382× |
| floor | 1,024 elements | 658.8 | 460.4 | 1.431× |
| subtract | 1,024 elements | 850.6 | 592.1 | 1.437× |
| ceil | 1,024 elements | 679.0 | 459.9 | 1.476× |
| add | 3 elements | 397.0 | 261.7 | 1.517× |
| integer operator.true divide | 1,024 elements, int64 | 3,237.0 | 2,064.4 | 1.568× |
| integer divide | 1,024 elements, int64 | 2,532.6 | 1,612.0 | 1.571× |
| integer true divide | 1,024 elements, int64 | 2,558.7 | 1,622.1 | 1.577× |
| subtract | 3 elements | 405.2 | 256.0 | 1.583× |
| divide | 1,024 elements | 928.7 | 583.8 | 1.591× |
| true divide | 1,024 elements | 983.3 | 605.7 | 1.623× |
| hypot | 1,024 elements | 10,063.7 | 6,157.9 | 1.634× |
| sqrt out | 512 elements | 850.0 | 520.0 | 1.635× |
| integer negative | 1,024 elements, int64 | 648.1 | 394.6 | 1.642× |
| multiply | 3 elements | 408.7 | 247.3 | 1.653× |
| integer floor divide | 3 elements, int64 | 428.1 | 257.2 | 1.664× |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.692× |
| 3D vector addition | pre-existing rows | 428.0 | 249.5 | 1.715× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,457.8 | 11,722.7 | 1.745× |
| 2D vector addition | pre-existing rows | 430.3 | 246.5 | 1.746× |
| 2D vector subtraction | pre-existing rows | 422.8 | 241.6 | 1.750× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,702.1 | 89,928.4 | 1.754× |
| 3D vector subtraction | pre-existing rows | 428.7 | 244.4 | 1.754× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,300.0 | 1.769× |
| 3D vector component-wise multiplication | pre-existing rows | 432.1 | 243.2 | 1.777× |
| 2D vector component-wise multiplication | pre-existing rows | 428.8 | 240.0 | 1.787× |
| integer add | 1,024 elements, int64 | 785.3 | 434.2 | 1.809× |
| degrees | 3 elements | 358.0 | 196.0 | 1.827× |
| Arguments: fmax zero out | 512 × 3, float64 | 1,600.0 | 870.0 | 1.839× |
| negative | 1,024 elements | 629.3 | 341.6 | 1.842× |
| rad2deg | 3 elements | 360.3 | 193.9 | 1.858× |
| integer remainder | 3 elements, int64 | 430.7 | 231.7 | 1.859× |
| integer mod | 3 elements, int64 | 430.7 | 231.0 | 1.865× |
| floor divide | 1,024 elements | 8,448.1 | 4,508.6 | 1.874× |
| radians | 3 elements | 366.2 | 195.2 | 1.876× |
| where(condition): 1d | 8 elements | 470.0 | 250.0 | 1.880× |
| hypot | 3 elements | 408.0 | 216.8 | 1.882× |
| deg2rad | 3 elements | 367.9 | 195.3 | 1.884× |
| multiply | 1,024 elements | 741.2 | 392.7 | 1.887× |
| Arguments: fmin zero out | 512 × 3, float64 | 1,560.1 | 825.0 | 1.891× |
| absolute | 1,024 elements | 660.2 | 346.7 | 1.904× |
| bitwise not | 3 elements | 356.5 | 186.5 | 1.912× |
| integer abs | 1,024 elements, int64 | 702.0 | 367.1 | 1.912× |
| integer absolute | 1,024 elements, int64 | 705.7 | 368.1 | 1.917× |
| integer operator.negative | 1,024 elements, int64 | 679.9 | 353.1 | 1.926× |
| invert | 3 elements | 356.2 | 184.7 | 1.929× |
| Arguments: round decimals | 8 × 3, float64 | 2,884.5 | 1,491.0 | 1.935× |
| integer operator.remainder | 3 elements, int64 | 454.8 | 231.7 | 1.963× |
| abs | 1,024 elements | 656.3 | 333.3 | 1.969× |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 411.8 | 208.0 | 1.980× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 200.0 | 0.900× |
| Array method: tobytes | 1,024 elements | 278.0 | 300.9 | 0.924× |
| Arguments: asarray copy | 8 × 3, float64 | 172.0 | 178.0 | 0.966× |
| asarray | 1,024 elements | 105.0 | 107.8 | 0.974× |
| ascontiguousarray | 1,024 elements | 107.3 | 109.5 | 0.980× |
| asarray | 3 elements | 107.3 | 107.8 | 0.995× |
| ascontiguousarray | 3 elements | 111.0 | 109.8 | 1.011× |
| Array method: tolist.rows | 1,024 × 3 float64 | 132,947.0 | 129,236.2 | 1.029× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,684.5 | 113,100.5 | 1.032× |
| Array method: tolist | 3 elements | 212.0 | 202.4 | 1.047× |
| Array method: tolist | 1,024 elements | 25,717.4 | 24,521.9 | 1.049× |
| Array method: tolist.rows | 3 × 3 float64 | 348.0 | 309.3 | 1.125× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,025.9 | 97,599.2 | 1.127× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 90,800.6 | 79,750.5 | 1.139× |
| Array method: tobytes | 3 elements | 160.1 | 137.6 | 1.164× |
| Array protocol: reversed | 3 int64 elements | 462.1 | 394.7 | 1.171× |
| Array method: tolist.rows.int | 3 × 3 int64 | 258.8 | 207.8 | 1.245× |
| float64 | scalar 1,024 | 204.0 | 139.5 | 1.462× |
| float64 | scalar 3 | 199.8 | 135.8 | 1.471× |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.0 | 910.0 | 1.533× |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 610.0 | 1.607× |
| Arguments: asarray dtype | 512 × 3, float64 | 1,280.1 | 780.0 | 1.641× |
| iterable | 1,024 elements | 183.5 | 111.0 | 1.653× |
| iterable | 3 elements | 185.0 | 110.8 | 1.670× |
| Arguments: empty like shape | 8 × 3, float64 | 470.3 | 281.5 | 1.671× |
| frombuffer.writable | 1,024 elements | 318.0 | 175.3 | 1.814× |
| Arguments: empty like shape | 512 × 3, float64 | 580.0 | 305.0 | 1.902× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 566.0 | 296.3 | 1.910× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 640.0 | 325.0 | 1.969× |
| Array method: tolistoftuples | 3 × 3 float64 | 599.0 | 303.8 | 1.972× |
| Arguments: asarray dtype | 8 × 3, float64 | 575.0 | 290.0 | 1.983× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: subtract | 16 × 8, float64, transposed | 580.3 | 451.8 | 1.284× |
| Column-major output: multiply | 16 × 8, float64, transposed | 533.5 | 408.3 | 1.307× |
| Column-major output: add | 16 × 8, float64, transposed | 570.5 | 424.8 | 1.343× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 595.0 | 436.3 | 1.364× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 653.0 | 374.5 | 1.744× |
| Column-major output: divide | 16 × 8, float64, transposed | 616.3 | 351.3 | 1.754× |
| Column-major output: add | 16 × 8, int64, transposed | 571.0 | 320.8 | 1.780× |
| Column-major output: floor | 16 × 8, float64, transposed | 556.8 | 308.0 | 1.808× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 658.5 | 361.5 | 1.822× |
| Column-major output: absolute | 16 × 8, float64, transposed | 541.5 | 295.0 | 1.836× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 552.8 | 300.5 | 1.840× |
| Column-major output: negative | 16 × 8, float64, transposed | 553.5 | 300.8 | 1.840× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 570.3 | 308.3 | 1.850× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 530.5 | 286.5 | 1.852× |
| Column-major output: less equal | 16 × 8, float64, transposed | 582.3 | 313.8 | 1.856× |
| Column-major output: not equal | 16 × 8, float64, transposed | 614.5 | 331.0 | 1.856× |
| Column-major output: square | 16 × 8, float64, transposed | 550.0 | 296.0 | 1.858× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 550.3 | 295.0 | 1.865× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 529.3 | 281.8 | 1.878× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 590.8 | 314.3 | 1.880× |
| Column-major output: logical and | 128 × 256, float64, transposed | 36,134.6 | 19,016.6 | 1.900× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 539.8 | 282.0 | 1.914× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 541.0 | 282.3 | 1.916× |
| Column-major output: greater | 16 × 8, float64, transposed | 550.0 | 286.3 | 1.921× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 539.5 | 280.8 | 1.921× |
| Column-major output: equal | 16 × 8, float64, transposed | 547.3 | 284.5 | 1.924× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 621.5 | 323.0 | 1.924× |
| Column-major output: logical not | 16 × 8, float64, transposed | 646.8 | 335.0 | 1.931× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 589.8 | 303.8 | 1.941× |
| Column-major output: invert | 16 × 8, int64, transposed | 548.5 | 280.3 | 1.957× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 1,536.8 | 1,183.8 | 1.298× |
| Output reuse: ceil | 512 × 3, float64 | 806.5 | 577.8 | 1.396× |
| Output reuse: trunc | 8 × 3, float64 | 371.3 | 264.3 | 1.405× |
| Output reuse: clip | 512 × 3, float64 | 3,237.0 | 2,298.0 | 1.409× |
| Output reuse: floor | 512 × 3, float64 | 820.5 | 581.3 | 1.411× |
| Output reuse: square | 8 × 3, float64 | 387.0 | 266.5 | 1.452× |
| Output reuse: divide | 512 × 3, float64 | 1,330.8 | 914.0 | 1.456× |
| Output reuse: floor divide | 8 × 3, float64 | 688.5 | 462.3 | 1.489× |
| Output reuse: hypot | 512 × 3, float64 | 12,134.7 | 7,998.9 | 1.517× |
| Output reuse: divmod | 8 × 3, float64 | 1,321.8 | 840.8 | 1.572× |
| Output reuse: remainder | 8 × 3, float64 | 702.3 | 395.8 | 1.774× |
| Output reuse: subtract | 512 × 3, float64 | 862.0 | 485.0 | 1.777× |
| Output reuse: add | 512 × 3, float64 | 919.5 | 513.3 | 1.791× |
| Output reuse: negative | 512 × 3, float64 | 733.3 | 409.3 | 1.792× |
| Output reuse: abs | 512 × 3, float64 | 705.3 | 390.8 | 1.805× |
| Output reuse: right shift | 512 × 3, int64 | 1,216.0 | 661.8 | 1.837× |
| Output reuse: multiply | 512 × 3, float64 | 886.3 | 480.5 | 1.845× |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 19,850.8 | 10,452.7 | 1.899× |
| Output reuse: degrees | 8 × 3, float64 | 386.5 | 198.7 | 1.945× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,286.1 | 2,582.2 | 1.273× |
| isfinite | 1,024 elements | 669.3 | 442.0 | 1.514× |
| less | 1,024 elements | 584.3 | 345.6 | 1.691× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,088.6 | 5,205.7 | 1.746× |
| not equal | 1,024 elements | 607.3 | 332.3 | 1.828× |
| less equal | 1,024 elements | 596.2 | 321.2 | 1.856× |
| greater | 1,024 elements | 592.8 | 317.5 | 1.867× |
| equal | 1,024 elements | 604.6 | 323.5 | 1.869× |
| isclose | 128 × 128, strided int64, broadcast column | 80,170.2 | 42,335.9 | 1.894× |
| isnan | 3 elements | 398.0 | 209.0 | 1.904× |
| greater equal | 1,024 elements | 605.5 | 317.1 | 1.909× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,585.5 | 4,984.4 | 1.923× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,119.3 | 3,162.8 | 1.935× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,674.1 | 1,881.8 | 1.952× |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 402.0 | 205.3 | 1.958× |
| isinf | 1,024 elements | 655.3 | 330.0 | 1.986× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,214.4 | 15,115.0 | 0.808× |
| argsort | 16 × 64, finite float64, strided axis 0 | 8,090.6 | 7,433.4 | 1.088× |
| sort | 16 × 64, finite float64, strided axis 0 | 8,664.1 | 7,627.6 | 1.136× |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,848.4 | 6,725.9 | 1.167× |
| Order queries: argmin | 256 × 128 float64, reversed | 21,379.8 | 18,187.0 | 1.176× |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,384.6 | 2,794.0 | 1.569× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,595.1 | 4,675.8 | 1.624× |
| sort | 256 × 64, finite float64, strided axis 0 | 451,817.6 | 264,525.5 | 1.708× |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,453.1 | 4,755.3 | 1.778× |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,577.8 | 278,244.2 | 1.781× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 409,843.5 | 222,973.2 | 1.838× |
| interp.periodic | 1,024 elements | 38,892.6 | 19,822.3 | 1.962× |
| argsort | 64 × 64, bool, strided axis 0 | 27,682.7 | 14,080.7 | 1.966× |
| interp | 128 × 128, strided float64 queries, 2 samples | 75,450.6 | 38,367.3 | 1.967× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 450,280.3 | 228,866.2 | 1.967× |
| Arguments: bincount weights | 8 elements | 579.8 | 293.5 | 1.975× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 1,024 elements | 313.8 | 296.3 | 1.059× |
| Array method: transpose | 3 elements | 316.5 | 284.5 | 1.112× |
| Array method: reshape | 1,024 elements | 267.0 | 236.3 | 1.130× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,310.0 | 1,990.1 | 1.161× |
| Array method: ravel | 3 elements | 189.5 | 151.9 | 1.248× |
| Array method: ravel | 1,024 elements | 191.6 | 151.3 | 1.266× |
| Array method: reshape | 3 elements | 267.5 | 208.1 | 1.285× |
| Arguments: concatenate dtype | 8 × 3, float64 | 997.3 | 600.0 | 1.662× |
| Array method: flatten | 3 elements | 297.2 | 175.1 | 1.697× |
| concatenate | 1,024 elements | 1,106.3 | 617.8 | 1.791× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,559.5 | 1,317.3 | 1.943× |
| concatenate | 3 elements | 652.8 | 334.8 | 1.950× |
| squeeze | 1 × 16 × 64 | 367.3 | 185.5 | 1.980× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,302.8 | 1,882.4 | 1.755× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,293.4 | 1,859.8 | 1.771× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,382.4 | 779.7 | 1.773× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,359.4 | 754.3 | 1.802× |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 955.5 | 518.4 | 1.843× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.4 | 756.3 | 1.854× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,426.2 | 756.3 | 1.886× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,893.0 | 2,062.9 | 1.887× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 682.8 | 1.904× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,589.1 | 1,871.9 | 1.917× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 674.2 | 1.928× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.3 | 682.4 | 1.935× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,726.6 | 1,910.2 | 1.951× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| random.rand | 1,024 elements | 6,336.8 | 6,807.9 | 0.931× |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 200.0 | 0.950× |
| Arguments: array copy | 8 × 3, float64 | 176.5 | 177.0 | 0.997× |
| random.uniform | 1,024 elements | 8,187.6 | 7,053.1 | 1.161× |
| zeros | 1,024 elements | 340.9 | 240.7 | 1.416× |
| zeros | 3 elements | 208.5 | 145.2 | 1.436× |
| random.seed | seed value | 1,640.8 | 957.3 | 1.714× |
| Array method: copy | 3 elements | 294.3 | 170.0 | 1.731× |
| empty like | 3 elements | 343.5 | 179.3 | 1.916× |
| Array method: all | 1,024 elements | 1,690.5 | 866.7 | 1.951× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,576.2 | 14,050.5 | 1.109× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 37,143.9 | 32,538.5 | 1.142× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 119,857.6 | 91,097.1 | 1.316× |
| vector norm: ord=3, axis=0 | 512 elements | 12,934.4 | 8,891.6 | 1.455× |
| vector norm: ord=-2, axis=0 | 512 elements | 13,967.2 | 8,672.4 | 1.611× |
| Array method: max | 1,024 elements | 888.5 | 520.2 | 1.708× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,800.4 | 89,484.4 | 1.763× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,608.3 | 11,531.9 | 1.787× |
| Array method: min | 1,024 elements | 904.4 | 470.5 | 1.922× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,820.6 | 24,439.3 | 0.934× |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,082.0 | 1,938.0 | 1.590× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,757.6 | 2,174.3 | 1.728× |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 26,645.2 | 14,521.0 | 1.835× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,216.8 | 660.9 | 1.841× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,399.6 | 738.3 | 1.896× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,728.1 | 892.2 | 1.937× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,424.6 | 735.2 | 1.938× |
