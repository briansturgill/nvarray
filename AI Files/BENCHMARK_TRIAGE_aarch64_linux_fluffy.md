# Benchmark triage below 2.0× NumPy

156 cases to review out of 278 below the cutoff. The performance triage ignore list covers 122.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 42 | 1.148× |
| Other elementwise and scalar operations | 30 | 1.173× |
| Conversion and array protocol | 28 | 0.965× |
| Assembly and shape | 18 | 1.099× |
| Reversed-row elementwise | 13 | 1.729× |
| Broadcast elementwise | 11 | 1.679× |
| Creation and copy | 8 | 1.077× |
| Reusable output | 4 | 1.362× |
| Predicates and comparisons | 1 | 1.984× |
| Reductions and linear algebra | 1 | 1.938× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,977.5 | 5,208.0 | 1.148× |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,968.5 | 4,633.0 | 1.288× |
| Column-major output: add | 128 × 256, float64, transposed | 8,827.0 | 6,720.8 | 1.313× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 322.0 | 186.0 | 1.731× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 335.7 | 192.5 | 1.744× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.3 | 196.5 | 1.788× |
| Column-major output: equal | 16 × 8, float64, transposed | 362.5 | 197.3 | 1.837× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 324.7 | 176.3 | 1.842× |
| Column-major output: less equal | 16 × 8, float64, transposed | 361.0 | 195.8 | 1.844× |
| Column-major output: less | 16 × 8, float64, transposed | 362.5 | 196.5 | 1.845× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.3 | 186.2 | 1.849× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 374.7 | 202.0 | 1.855× |
| Column-major output: greater | 16 × 8, float64, transposed | 351.0 | 188.7 | 1.860× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 328.0 | 175.3 | 1.871× |
| Column-major output: not equal | 16 × 8, float64, transposed | 349.5 | 186.2 | 1.877× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 316.0 | 168.2 | 1.879× |
| Column-major output: add | 16 × 8, int64, transposed | 374.5 | 199.0 | 1.882× |
| Column-major output: square | 16 × 8, float64, transposed | 343.2 | 182.3 | 1.883× |
| Column-major output: multiply | 16 × 8, float64, transposed | 371.0 | 196.7 | 1.886× |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.7 | 196.0 | 1.891× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 331.3 | 175.0 | 1.893× |
| Column-major output: add | 16 × 8, float64, transposed | 358.0 | 189.0 | 1.894× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 345.5 | 182.3 | 1.895× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 381.7 | 200.0 | 1.908× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,093.3 | 3,184.8 | 1.913× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 362.0 | 189.0 | 1.915× |
| Column-major output: divide | 16 × 8, float64, transposed | 371.5 | 193.5 | 1.920× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 366.2 | 190.7 | 1.920× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 351.3 | 182.5 | 1.925× |
| Column-major output: negative | 16 × 8, float64, transposed | 345.0 | 178.5 | 1.933× |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.5 | 171.5 | 1.939× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 369.0 | 190.0 | 1.942× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 356.7 | 183.5 | 1.944× |
| Column-major output: invert | 16 × 8, int64, transposed | 347.0 | 178.5 | 1.944× |
| Column-major output: floor | 128 × 256, float64, transposed | 5,745.2 | 2,922.2 | 1.966× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,050.3 | 3,067.0 | 1.973× |
| Column-major output: logical or | 16 × 8, float64, transposed | 395.2 | 200.2 | 1.974× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 347.5 | 176.0 | 1.974× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 362.8 | 183.7 | 1.975× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 379.5 | 191.3 | 1.984× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,925.5 | 2,972.8 | 1.993× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 355.5 | 178.2 | 1.995× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,222.0 | 1,041.4 | 1.173× |
| in-place power | 3 elements | 500.0 | 400.0 | 1.250× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,389.2 | 1,061.7 | 1.308× |
| sqrt | 1,024 elements | 639.5 | 408.4 | 1.566× |
| sqrt out | 512 elements | 475.0 | 290.0 | 1.638× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.750× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.800× |
| integer subtract | 1,024 elements, int64 | 490.6 | 272.1 | 1.803× |
| radians | 3 elements | 214.3 | 117.5 | 1.824× |
| deg2rad | 3 elements | 215.9 | 117.7 | 1.834× |
| where(condition): 1d | 8 elements | 315.0 | 170.0 | 1.853× |
| rad2deg | 3 elements | 217.0 | 116.0 | 1.871× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.875× |
| integer mod | 3 elements, int64 | 244.1 | 129.9 | 1.879× |
| divide | 1,024 elements | 506.7 | 268.8 | 1.885× |
| true divide | 1,024 elements | 486.4 | 254.6 | 1.910× |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 460.0 | 1.913× |
| degrees | 3 elements | 226.9 | 117.5 | 1.931× |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.933× |
| bitwise or | 1,024 elements | 498.6 | 253.3 | 1.968× |
| integer floor divide | 3 elements, int64 | 250.6 | 127.1 | 1.972× |
| integer operator.power | 3 elements, int64 | 268.0 | 135.5 | 1.978× |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 460.0 | 1.978× |
| bitwise and | 1,024 elements | 530.5 | 267.5 | 1.983× |
| integer maximum | 1,024 elements, int64 | 462.9 | 233.3 | 1.984× |
| integer divmod | 3 elements, int64 | 563.1 | 283.2 | 1.988× |
| logical and | 3 elements | 246.4 | 123.6 | 1.994× |
| integer multiply | 1,024 elements, int64 | 665.1 | 333.5 | 1.994× |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 999.9 | 500.0 | 2.000× |
| in-place power | 1,024 elements | 999.9 | 500.0 | 2.000× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 69.5 | 72.0 | 0.965× |
| Array method: tolist | 3 elements | 128.5 | 132.3 | 0.971× |
| ascontiguousarray | 1,024 elements | 69.8 | 71.5 | 0.976× |
| ascontiguousarray | 3 elements | 70.3 | 71.5 | 0.983× |
| asarray | 3 elements | 70.0 | 71.0 | 0.986× |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,472.6 | 84,985.6 | 1.041× |
| Array method: tobytes | 1,024 elements | 220.7 | 210.8 | 1.047× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,354.1 | 72,795.6 | 1.049× |
| Array method: tolist | 1,024 elements | 16,641.1 | 15,444.0 | 1.078× |
| Array method: tobytes | 3 elements | 97.3 | 87.2 | 1.116× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,552.7 | 53,098.2 | 1.122× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,830.7 | 65,796.3 | 1.122× |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 99.3 | 1.123× |
| Array method: tolist.rows | 3 × 3 float64 | 241.5 | 213.8 | 1.130× |
| Array protocol: reversed | 3 int64 elements | 278.8 | 242.8 | 1.148× |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.154× |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 118.3 | 1.179× |
| float64 | scalar 3 | 122.8 | 80.5 | 1.525× |
| float64 | scalar 1,024 | 123.3 | 80.8 | 1.526× |
| iterable | 1,024 elements | 119.0 | 70.3 | 1.693× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.696× |
| iterable | 3 elements | 119.0 | 69.5 | 1.712× |
| Array protocol: unpickle | 1,024 int64 elements | 2,794.9 | 1,503.6 | 1.859× |
| Arguments: empty like shape | 512 × 3, float64 | 375.0 | 200.0 | 1.875× |
| frombuffer.writable | 1,024 elements | 202.0 | 106.5 | 1.897× |
| frombuffer.writable | 3 elements | 203.0 | 106.5 | 1.906× |
| Arguments: empty like shape | 8 × 3, float64 | 309.0 | 159.5 | 1.937× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 350.0 | 177.5 | 1.972× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 167.2 | 152.2 | 1.099× |
| Array method: transpose | 1,024 elements | 194.0 | 168.2 | 1.153× |
| Array method: transpose | 3 elements | 205.3 | 171.7 | 1.196× |
| Array method: ravel | 3 elements | 114.3 | 94.1 | 1.215× |
| Array method: ravel | 1,024 elements | 113.9 | 92.5 | 1.231× |
| Array method: reshape | 3 elements | 168.7 | 131.4 | 1.284× |
| Array method: flatten | 3 elements | 179.1 | 102.8 | 1.742× |
| Array method: flatten | 1,024 elements | 354.5 | 191.9 | 1.847× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 853.5 | 458.8 | 1.860× |
| concatenate | 1,024 elements | 795.0 | 419.2 | 1.896× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 851.5 | 445.2 | 1.913× |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.939× |
| concatenate | 3 elements | 432.3 | 220.5 | 1.961× |
| Arguments: concatenate dtype | 8 × 3, float64 | 536.5 | 271.5 | 1.976× |
| squeeze | 1 × 16 × 64 | 257.2 | 129.5 | 1.986× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 461.5 | 232.0 | 1.989× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 498.5 | 250.0 | 1.994× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 502.5 | 251.8 | 1.996× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 956.3 | 553.1 | 1.729× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.8 | 534.8 | 1.795× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,609.8 | 860.2 | 1.871× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 671.5 | 357.4 | 1.879× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,617.6 | 855.5 | 1.891× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,625.8 | 857.0 | 1.897× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,860.2 | 978.1 | 1.902× |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 645.7 | 334.4 | 1.931× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 694.5 | 359.4 | 1.932× |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,635.2 | 843.0 | 1.940× |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 660.9 | 339.8 | 1.945× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 698.4 | 357.8 | 1.952× |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 664.1 | 339.1 | 1.958× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,960.9 | 5,337.5 | 1.679× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,972.7 | 5,336.3 | 1.681× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,062.9 | 5,303.9 | 1.709× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,457.4 | 5,528.1 | 1.711× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,778.5 | 4,962.9 | 1.769× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,210.9 | 5,062.9 | 1.819× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,246.5 | 4,982.8 | 1.856× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,322.6 | 4,901.6 | 1.902× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,834.4 | 5,076.2 | 1.937× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.8 | 4,861.7 | 1.975× |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,384.4 | 1,201.6 | 1.984× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.077× |
| Arguments: array copy | 8 × 3, float64 | 111.5 | 100.0 | 1.115× |
| zeros | 1,024 elements | 216.0 | 176.0 | 1.227× |
| zeros | 3 elements | 135.3 | 87.7 | 1.543× |
| Array method: copy | 3 elements | 173.6 | 101.0 | 1.719× |
| Array method: copy | 1,024 elements | 364.0 | 197.2 | 1.846× |
| array | 3 elements | 216.2 | 111.0 | 1.948× |
| empty like | 3 elements | 219.2 | 109.8 | 1.996× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 732.5 | 538.0 | 1.362× |
| Output reuse: trunc | 512 × 3, float64 | 395.8 | 200.3 | 1.976× |
| Output reuse: divmod | 8 × 3, float64 | 712.0 | 359.5 | 1.981× |
| Output reuse: isfinite | 512 × 3, float64 | 376.2 | 188.5 | 1.996× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| integer greater | 1,024 elements, int64 | 411.7 | 207.5 | 1.984× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.938× |
