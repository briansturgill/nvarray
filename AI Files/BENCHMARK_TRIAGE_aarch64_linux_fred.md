# Benchmark triage below 2.0× NumPy

186 cases to review out of 309 below the cutoff. The performance triage ignore list covers 123.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 57 | 1.172× |
| Column-major elementwise | 38 | 1.281× |
| Conversion and array protocol | 28 | 0.975× |
| Assembly and shape | 14 | 1.108× |
| Broadcast elementwise | 11 | 0.608× |
| Reversed-row elementwise | 10 | 0.654× |
| Reductions and linear algebra | 9 | 1.519× |
| Predicates and comparisons | 8 | 1.091× |
| Creation and copy | 7 | 1.072× |
| Reusable output | 3 | 1.375× |
| Indexing and assignment | 1 | 0.944× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,046.8 | 893.1 | 1.172× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,186.1 | 908.1 | 1.306× |
| in-place power | 3 elements | 795.5 | 597.0 | 1.332× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,012.0 | 708.0 | 1.429× |
| integer operator.add | 3 elements, int64 | 238.6 | 163.4 | 1.460× |
| in-place bitwise or | 3 elements | 895.5 | 597.0 | 1.500× |
| in-place bitwise and | 3 elements | 896.0 | 597.0 | 1.501× |
| in-place bitwise xor | 3 elements | 896.0 | 597.0 | 1.501× |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 911.1 | 607.0 | 1.501× |
| sqrt | 1,024 elements | 525.6 | 343.2 | 1.531× |
| sqrt out | 512 elements | 445.1 | 283.2 | 1.572× |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,112.9 | 708.0 | 1.572× |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,112.9 | 707.9 | 1.572× |
| in-place power | 1,024 elements | 1,094.5 | 696.0 | 1.573× |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 961.0 | 607.0 | 1.583× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,316.0 | 809.0 | 1.627× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,669.0 | 1,012.0 | 1.649× |
| in-place left shift | 3 elements | 994.0 | 597.0 | 1.665× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,517.0 | 911.0 | 1.665× |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 607.0 | 1.666× |
| in-place right shift | 3 elements | 994.5 | 597.0 | 1.666× |
| in-place floor divide | 3 elements | 995.0 | 597.0 | 1.667× |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 708.0 | 1.715× |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 707.9 | 1.715× |
| in-place bitwise and | 1,024 elements | 1,194.0 | 696.0 | 1.716× |
| in-place bitwise or | 1,024 elements | 1,194.0 | 696.0 | 1.716× |
| in-place right shift | 1,024 elements | 1,194.0 | 696.0 | 1.716× |
| in-place left shift | 1,024 elements | 1,194.1 | 696.0 | 1.716× |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 695.9 | 1.716× |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,416.0 | 809.0 | 1.750× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,619.0 | 911.1 | 1.777× |
| logical and | 3 elements | 212.3 | 118.3 | 1.795× |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,377.5 | 1,315.0 | 1.808× |
| where(condition): 1d | 8 elements | 293.4 | 161.9 | 1.812× |
| integer multiply | 1,024 elements, int64 | 545.6 | 300.2 | 1.817× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,314.9 | 708.0 | 1.857× |
| 3D vector component-wise division | pre-existing rows | 222.2 | 119.5 | 1.859× |
| sqrt out | 8 elements | 283.3 | 151.8 | 1.866× |
| integer minimum | 1,024 elements, int64 | 392.8 | 207.5 | 1.893× |
| true divide | 1,024 elements | 444.3 | 233.2 | 1.905× |
| divide | 1,024 elements | 444.8 | 232.7 | 1.911× |
| rad2deg | 3 elements | 201.6 | 105.4 | 1.913× |
| integer maximum | 1,024 elements, int64 | 405.5 | 211.9 | 1.914× |
| deg2rad | 3 elements | 197.9 | 103.4 | 1.914× |
| integer operator.multiply | 1,024 elements, int64 | 581.0 | 303.2 | 1.916× |
| bitwise and | 1,024 elements | 433.2 | 225.9 | 1.918× |
| degrees | 3 elements | 202.5 | 105.5 | 1.919× |
| Arguments: fmax zero out | 512 × 3, float64 | 766.0 | 397.9 | 1.925× |
| radians | 3 elements | 201.8 | 104.7 | 1.927× |
| bitwise or | 1,024 elements | 436.1 | 225.5 | 1.934× |
| integer subtract | 1,024 elements, int64 | 438.0 | 226.2 | 1.936× |
| add | 1,024 elements | 428.7 | 217.8 | 1.968× |
| integer minimum | 3 elements, int64 | 201.7 | 102.3 | 1.972× |
| fmin | 1,024 elements | 418.9 | 211.5 | 1.981× |
| integer floor divide | 3 elements, int64 | 208.2 | 104.9 | 1.985× |
| multiply | 1,024 elements | 425.1 | 213.5 | 1.991× |
| in-place mod | 3 elements | 995.0 | 498.0 | 1.998× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,146.3 | 4,017.2 | 1.281× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 275.8 | 158.2 | 1.743× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 267.0 | 152.4 | 1.752× |
| Column-major output: square | 16 × 8, float64, transposed | 312.9 | 175.3 | 1.785× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 338.0 | 187.8 | 1.800× |
| Column-major output: divide | 16 × 8, float64, transposed | 301.5 | 166.9 | 1.806× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 267.3 | 147.6 | 1.811× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 288.5 | 157.7 | 1.829× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 266.7 | 143.7 | 1.856× |
| Column-major output: equal | 16 × 8, float64, transposed | 297.4 | 160.1 | 1.858× |
| Column-major output: less | 16 × 8, float64, transposed | 311.7 | 167.6 | 1.860× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 306.7 | 164.9 | 1.860× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 333.4 | 179.2 | 1.860× |
| Column-major output: less equal | 16 × 8, float64, transposed | 300.7 | 161.4 | 1.863× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 308.2 | 165.4 | 1.863× |
| Column-major output: add | 16 × 8, float64, transposed | 304.5 | 163.4 | 1.864× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 291.8 | 156.5 | 1.865× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 304.2 | 162.9 | 1.867× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 269.9 | 143.9 | 1.876× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 309.7 | 165.1 | 1.876× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 313.1 | 166.3 | 1.883× |
| Column-major output: subtract | 16 × 8, float64, transposed | 304.7 | 160.9 | 1.894× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 294.3 | 155.3 | 1.895× |
| Column-major output: add | 16 × 8, int64, transposed | 309.4 | 163.1 | 1.897× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 294.5 | 155.0 | 1.900× |
| Column-major output: invert | 16 × 8, int64, transposed | 284.5 | 149.6 | 1.902× |
| Column-major output: floor | 128 × 256, float64, transposed | 4,906.5 | 2,579.0 | 1.902× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 300.9 | 157.2 | 1.914× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,189.6 | 2,698.0 | 1.923× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 292.1 | 151.7 | 1.926× |
| Column-major output: multiply | 16 × 8, float64, transposed | 311.0 | 161.4 | 1.927× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,240.3 | 2,719.4 | 1.927× |
| Column-major output: greater | 16 × 8, float64, transposed | 348.0 | 180.4 | 1.929× |
| Column-major output: negative | 16 × 8, float64, transposed | 287.3 | 148.4 | 1.936× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 294.1 | 151.2 | 1.945× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 4,918.0 | 2,525.3 | 1.947× |
| Column-major output: not equal | 16 × 8, float64, transposed | 321.0 | 163.4 | 1.965× |
| Column-major output: floor | 16 × 8, float64, transposed | 289.0 | 145.9 | 1.981× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 58.9 | 60.4 | 0.975× |
| ascontiguousarray | 3 elements | 58.9 | 59.7 | 0.987× |
| asarray | 3 elements | 61.4 | 61.4 | 1.000× |
| Arguments: asarray copy | 8 × 3, float64 | 95.5 | 93.8 | 1.018× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,720.5 | 68,460.4 | 1.018× |
| Array method: tobytes | 1,024 elements | 192.9 | 186.5 | 1.034× |
| ascontiguousarray | 1,024 elements | 63.2 | 60.2 | 1.050× |
| Array method: tolist | 3 elements | 115.2 | 109.7 | 1.050× |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,244.5 | 77,174.3 | 1.053× |
| Arguments: asarray copy | 512 × 3, float64 | 149.2 | 139.3 | 1.071× |
| Array method: tolist | 1,024 elements | 14,530.3 | 13,548.4 | 1.072× |
| Array method: tobytes | 3 elements | 86.2 | 79.1 | 1.090× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,421.0 | 59,796.8 | 1.111× |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.6 | 110.4 | 1.120× |
| Array method: tolist.rows | 3 × 3 float64 | 196.6 | 173.6 | 1.132× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,683.6 | 47,952.4 | 1.140× |
| Array protocol: reversed | 3 int64 elements | 248.0 | 208.6 | 1.189× |
| float64 | scalar 1,024 | 107.1 | 71.2 | 1.504× |
| float64 | scalar 3 | 107.1 | 71.2 | 1.504× |
| iterable | 1,024 elements | 108.4 | 61.2 | 1.771× |
| Arguments: empty like shape | 512 × 3, float64 | 338.3 | 189.0 | 1.790× |
| Arguments: empty like shape | 8 × 3, float64 | 271.8 | 149.7 | 1.816× |
| iterable | 3 elements | 111.1 | 60.9 | 1.824× |
| frombuffer.writable | 1,024 elements | 167.0 | 89.7 | 1.862× |
| frombuffer.writable | 3 elements | 167.3 | 89.4 | 1.871× |
| Array protocol: unpickle | 1,024 int64 elements | 2,486.0 | 1,281.0 | 1.941× |
| Array method: tolistoftuples | 3 × 3 float64 | 322.1 | 164.2 | 1.962× |
| size | 3 elements | 183.5 | 93.1 | 1.971× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 175.3 | 158.2 | 1.108× |
| Array method: reshape | 1,024 elements | 148.6 | 128.6 | 1.156× |
| Array method: transpose | 1,024 elements | 170.8 | 139.0 | 1.229× |
| Array method: ravel | 1,024 elements | 101.7 | 79.0 | 1.287× |
| Array method: ravel | 3 elements | 102.1 | 79.3 | 1.288× |
| Array method: reshape | 3 elements | 147.3 | 112.8 | 1.306× |
| Arguments: method reshape copy | 512 × 3, float64 | 577.0 | 348.2 | 1.657× |
| Array method: flatten | 3 elements | 156.5 | 88.0 | 1.778× |
| Array method: flatten | 1,024 elements | 308.0 | 171.2 | 1.799× |
| concatenate | 1,024 elements | 731.1 | 394.5 | 1.853× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,354.1 | 719.4 | 1.882× |
| concatenate | 3 elements | 400.3 | 208.2 | 1.923× |
| Arguments: transpose axes | 512 × 3, float64 | 388.0 | 199.0 | 1.950× |
| squeeze | 1 × 16 × 64 | 210.5 | 106.6 | 1.975× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 644.9 | 1,060.3 | 0.608× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 7,821.2 | 5,370.2 | 1.456× |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,680.9 | 4,518.6 | 1.700× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,790.8 | 4,517.8 | 1.724× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,551.7 | 4,326.9 | 1.745× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,643.3 | 4,295.7 | 1.779× |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,694.6 | 906.6 | 1.869× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 7,923.5 | 4,132.1 | 1.918× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,033.0 | 4,164.9 | 1.929× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,178.8 | 4,163.3 | 1.964× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,325.0 | 4,183.5 | 1.990× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,818.7 | 2,780.9 | 0.654× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,813.5 | 2,728.0 | 0.665× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 850.4 | 460.4 | 1.847× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,451.9 | 771.0 | 1.883× |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,358.7 | 709.0 | 1.916× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 824.8 | 428.4 | 1.925× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,650.3 | 855.2 | 1.930× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,410.0 | 724.4 | 1.946× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,606.0 | 823.6 | 1.950× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,615.1 | 827.9 | 1.951× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| vector norm: ord=3, axis=0 | 512 elements | 5,332.6 | 3,510.0 | 1.519× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,034.9 | 1,619.0 | 1.875× |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,035.1 | 1,619.0 | 1.875× |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,035.1 | 1,618.1 | 1.876× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,035.1 | 1,618.1 | 1.876× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,732.0 | 1,417.0 | 1.928× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,732.0 | 1,417.0 | 1.928× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,732.0 | 1,416.1 | 1.929× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,833.0 | 1,417.0 | 1.999× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,158.1 | 2,895.1 | 1.091× |
| integer operator.greater | 3 elements, int64 | 239.1 | 175.7 | 1.361× |
| integer greater equal | 1,024 elements, int64 | 367.1 | 207.3 | 1.771× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,139.7 | 1,744.3 | 1.800× |
| greater | 1,024 elements | 379.3 | 197.5 | 1.921× |
| signbit | 3 elements | 203.3 | 104.6 | 1.944× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,279.5 | 1,669.5 | 1.964× |
| isfinite | 3 elements | 207.2 | 105.1 | 1.971× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 149.3 | 139.3 | 1.072× |
| Arguments: array copy | 8 × 3, float64 | 95.3 | 86.1 | 1.107× |
| zeros | 1,024 elements | 170.0 | 130.1 | 1.307× |
| zeros | 3 elements | 107.2 | 69.5 | 1.542× |
| Array method: copy | 3 elements | 154.5 | 86.0 | 1.797× |
| Array method: copy | 1,024 elements | 301.8 | 166.9 | 1.808× |
| empty like | 3 elements | 199.5 | 102.1 | 1.954× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 738.7 | 537.4 | 1.375× |
| Output reuse: floor | 512 × 3, float64 | 346.2 | 181.7 | 1.905× |
| Output reuse: trunc | 512 × 3, float64 | 345.2 | 176.0 | 1.961× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,574.7 | 4,846.6 | 0.944× |
