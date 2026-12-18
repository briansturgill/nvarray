# Benchmark triage below 2.0× NumPy

138 cases to review out of 245 below the cutoff. The performance triage ignore list covers 107.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 30 | 1.340× |
| Other elementwise and scalar operations | 28 | 1.190× |
| Conversion and array protocol | 26 | 0.988× |
| Assembly and shape | 13 | 1.053× |
| Reusable output | 12 | 1.336× |
| Reductions and linear algebra | 11 | 1.120× |
| Predicates and comparisons | 9 | 1.116× |
| Creation and copy | 5 | 1.182× |
| Reversed-row elementwise | 2 | 1.467× |
| Indexing and assignment | 1 | 1.725× |
| Sorting, search and interpolation | 1 | 1.886× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: floor | 128 × 256, float64, transposed | 5,554.6 | 4,146.1 | 1.340× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,828.1 | 4,221.4 | 1.381× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,801.3 | 7,761.3 | 1.392× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,950.5 | 4,245.8 | 1.402× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,977.3 | 7,754.4 | 1.416× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,410.5 | 5,913.9 | 1.422× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,448.5 | 5,920.3 | 1.427× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,939.9 | 4,154.4 | 1.430× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,930.1 | 4,142.4 | 1.432× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,444.8 | 5,894.1 | 1.433× |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,085.7 | 4,224.3 | 1.441× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,983.9 | 4,136.4 | 1.447× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,564.1 | 5,919.0 | 1.447× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,562.0 | 5,893.9 | 1.453× |
| Column-major output: invert | 128 × 256, int64, transposed | 6,082.9 | 4,184.3 | 1.454× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,677.4 | 5,910.7 | 1.468× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,157.2 | 4,175.5 | 1.475× |
| Column-major output: square | 128 × 256, float64, transposed | 6,090.5 | 4,123.5 | 1.477× |
| Column-major output: add | 128 × 256, int64, transposed | 8,777.5 | 5,936.7 | 1.479× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,708.1 | 5,883.9 | 1.480× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,719.1 | 5,880.9 | 1.483× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,754.2 | 5,878.2 | 1.489× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,761.0 | 5,843.6 | 1.499× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,835.7 | 5,882.7 | 1.502× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,884.1 | 5,900.8 | 1.506× |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,870.3 | 5,875.8 | 1.510× |
| Column-major output: add | 128 × 256, float64, transposed | 8,917.7 | 5,900.7 | 1.511× |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,890.8 | 5,845.3 | 1.521× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 291.1 | 149.4 | 1.948× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 290.7 | 147.8 | 1.967× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.6 | 1,051.8 | 1.190× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,098.5 | 89,092.3 | 1.213× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,875.6 | 11,169.7 | 1.242× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.4 | 1,075.3 | 1.380× |
| sqrt | 1,024 elements | 597.5 | 392.5 | 1.522× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,625.9 | 7,875.3 | 1.603× |
| maximum | 1,024 elements | 498.3 | 305.3 | 1.632× |
| sqrt out | 512 elements | 431.2 | 262.5 | 1.643× |
| minimum | 1,024 elements | 499.2 | 300.3 | 1.662× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 604.5 | 1.724× |
| bitwise and | 1,024 elements | 450.2 | 246.8 | 1.824× |
| bitwise or | 1,024 elements | 448.7 | 245.9 | 1.825× |
| bitwise xor | 1,024 elements | 449.6 | 245.9 | 1.828× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.834× |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 437.5 | 1.876× |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 433.4 | 1.894× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,082.0 | 51,418.6 | 1.908× |
| add | 1,024 elements | 456.4 | 238.9 | 1.910× |
| divide | 1,024 elements | 485.1 | 251.2 | 1.931× |
| integer operator.bitwise or | 1,024 elements, int64 | 464.8 | 240.3 | 1.934× |
| true divide | 1,024 elements | 486.0 | 251.1 | 1.935× |
| integer operator.bitwise and | 1,024 elements, int64 | 468.6 | 241.7 | 1.939× |
| right shift | 1,024 elements | 493.0 | 254.0 | 1.941× |
| operator.xor | 1,024 elements | 469.2 | 241.5 | 1.943× |
| subtract | 1,024 elements | 456.3 | 234.6 | 1.945× |
| left shift | 1,024 elements | 463.0 | 234.2 | 1.977× |
| divmod | 1,024 elements | 5,206.9 | 2,613.8 | 1.992× |
| operator.right shift | 1,024 elements | 502.5 | 251.9 | 1.995× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ascontiguousarray | 3 elements | 59.9 | 60.6 | 0.988× |
| ascontiguousarray | 1,024 elements | 60.2 | 60.5 | 0.995× |
| asarray | 3 elements | 60.0 | 60.1 | 0.998× |
| asarray | 1,024 elements | 60.1 | 60.0 | 1.002× |
| Array method: tobytes | 1,024 elements | 213.6 | 207.2 | 1.031× |
| Array protocol: reversed | 3 int64 elements | 207.4 | 190.5 | 1.089× |
| Array method: tobytes | 3 elements | 83.7 | 76.0 | 1.101× |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.105× |
| Array method: tolist | 1,024 elements | 12,109.2 | 10,877.9 | 1.113× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,702.5 | 46,760.1 | 1.127× |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,204.3 | 58,706.7 | 1.128× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,546.3 | 51,277.7 | 1.142× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,267.1 | 37,766.3 | 1.172× |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.181× |
| Arguments: asarray copy | 8 × 3, float64 | 100.3 | 81.7 | 1.228× |
| Array method: tolist.rows | 3 × 3 float64 | 172.7 | 133.5 | 1.294× |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.1 | 99.5 | 1.318× |
| float64 | scalar 3 | 86.5 | 61.5 | 1.407× |
| float64 | scalar 1,024 | 86.4 | 61.4 | 1.407× |
| iterable | 1,024 elements | 93.2 | 58.5 | 1.593× |
| iterable | 3 elements | 93.3 | 58.2 | 1.603× |
| frombuffer.writable | 3 elements | 147.0 | 84.2 | 1.746× |
| Array protocol: unpickle | 1,024 int64 elements | 2,080.2 | 1,119.8 | 1.858× |
| frombuffer.writable | 1,024 elements | 156.1 | 83.9 | 1.861× |
| size | 3 elements | 146.1 | 74.4 | 1.964× |
| size | 1,024 elements | 146.0 | 73.9 | 1.976× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 143.8 | 136.5 | 1.053× |
| Array method: transpose | 3 elements | 157.0 | 132.0 | 1.189× |
| Array method: transpose | 1,024 elements | 161.4 | 132.3 | 1.220× |
| Array method: reshape | 3 elements | 143.6 | 115.6 | 1.242× |
| Array method: ravel | 1,024 elements | 97.4 | 71.5 | 1.362× |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.364× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,402.2 | 929.1 | 1.509× |
| 2D tile | 48 × 64, reps (2, 3) | 5,390.5 | 3,281.9 | 1.642× |
| Array method: flatten | 1,024 elements | 338.7 | 192.2 | 1.762× |
| concatenate | 1,024 elements | 704.3 | 379.2 | 1.857× |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 312.5 | 1.947× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 862.4 | 440.4 | 1.958× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 869.4 | 440.0 | 1.976× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 711.8 | 532.6 | 1.336× |
| Output reuse: add | 32,768 elements, packed float64 | 8,526.2 | 5,840.7 | 1.460× |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,289.5 | 6,728.2 | 1.678× |
| Output reuse: invert | 512 × 3, int64 | 379.0 | 203.5 | 1.862× |
| Output reuse: floor | 512 × 3, float64 | 391.3 | 208.5 | 1.877× |
| Output reuse: square | 512 × 3, float64 | 389.3 | 203.4 | 1.914× |
| Output reuse: trunc | 512 × 3, float64 | 391.6 | 202.8 | 1.931× |
| Output reuse: abs | 512 × 3, float64 | 394.1 | 203.9 | 1.933× |
| Output reuse: negative | 512 × 3, float64 | 394.8 | 203.5 | 1.940× |
| Output reuse: add | 1,024 elements, packed float64 | 409.7 | 208.3 | 1.967× |
| Output reuse: fmax | 512 × 3, float64 | 771.4 | 388.3 | 1.987× |
| Output reuse: fmin | 512 × 3, float64 | 770.7 | 387.5 | 1.989× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| vector norm: ord=3, axis=0 | 512 elements | 6,247.5 | 5,578.1 | 1.120× |
| vector norm: ord=-2, axis=0 | 512 elements | 6,719.6 | 5,772.4 | 1.164× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,629.1 | 88,777.6 | 1.224× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,112.0 | 15,550.1 | 1.229× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,096.4 | 11,114.5 | 1.268× |
| vector norm: ord=2, axis=0 | 512 elements | 1,323.8 | 779.8 | 1.698× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,933.5 | 7,072.8 | 1.829× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,145.5 | 1.891× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,166.0 | 1.894× |
| integer operator.matmul | 1,024 elements, int64 | 840.5 | 430.4 | 1.953× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,084.0 | 1.999× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,561.7 | 3,190.2 | 1.116× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,562.1 | 2,794.1 | 1.275× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,562.0 | 2,791.2 | 1.276× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,552.8 | 2,555.2 | 1.390× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,532.1 | 3,197.9 | 1.730× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,526.0 | 2,930.3 | 1.886× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,339.1 | 1,238.6 | 1.889× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,540.4 | 2,852.2 | 1.943× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,537.0 | 2,848.3 | 1.944× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.182× |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 81.7 | 1.247× |
| zeros | 1,024 elements | 244.1 | 171.9 | 1.420× |
| Array method: copy | 1,024 elements | 332.1 | 191.0 | 1.739× |
| zeros | 3 elements | 126.7 | 72.2 | 1.755× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,622.6 | 1,106.1 | 1.467× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,660.8 | 1,089.8 | 1.524× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,472.2 | 1,433.3 | 1.725× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,952.8 | 32,319.5 | 1.886× |
