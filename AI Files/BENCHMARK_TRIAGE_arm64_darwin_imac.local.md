# Benchmark triage below 2.0× NumPy

143 cases to review out of 255 below the cutoff. The performance triage ignore list covers 112.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 30 | 1.241× |
| Conversion and array protocol | 28 | 0.982× |
| Other elementwise and scalar operations | 26 | 1.181× |
| Assembly and shape | 14 | 1.050× |
| Reusable output | 14 | 1.335× |
| Reductions and linear algebra | 11 | 1.129× |
| Predicates and comparisons | 9 | 1.121× |
| Creation and copy | 5 | 1.160× |
| Reversed-row elementwise | 4 | 1.475× |
| Indexing and assignment | 1 | 1.734× |
| Sorting, search and interpolation | 1 | 1.887× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,183.1 | 4,178.2 | 1.241× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,707.9 | 7,733.9 | 1.385× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,808.1 | 4,153.7 | 1.398× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,882.8 | 7,729.4 | 1.408× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,870.5 | 4,159.1 | 1.411× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,918.3 | 4,175.9 | 1.417× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,899.2 | 4,159.4 | 1.418× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,367.5 | 5,883.2 | 1.422× |
| Column-major output: invert | 128 × 256, int64, transposed | 5,921.6 | 4,157.0 | 1.424× |
| Column-major output: floor | 128 × 256, float64, transposed | 5,994.8 | 4,171.6 | 1.437× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,478.4 | 5,883.0 | 1.441× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,486.0 | 5,887.4 | 1.441× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,557.7 | 5,933.3 | 1.442× |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,032.1 | 4,180.9 | 1.443× |
| Column-major output: square | 128 × 256, float64, transposed | 6,008.6 | 4,147.6 | 1.449× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,615.5 | 5,923.4 | 1.454× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,676.6 | 5,905.8 | 1.469× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,631.2 | 5,868.0 | 1.471× |
| Column-major output: add | 128 × 256, int64, transposed | 8,749.2 | 5,941.3 | 1.473× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,078.6 | 4,126.1 | 1.473× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,661.0 | 5,861.0 | 1.478× |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,743.5 | 5,908.2 | 1.480× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,765.3 | 5,917.6 | 1.481× |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,758.1 | 5,889.6 | 1.487× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,722.4 | 5,858.2 | 1.489× |
| Column-major output: add | 128 × 256, float64, transposed | 8,791.0 | 5,890.7 | 1.492× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,770.5 | 5,866.4 | 1.495× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,789.0 | 5,870.8 | 1.497× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 292.3 | 149.3 | 1.957× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 291.1 | 148.6 | 1.959× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 59.2 | 60.4 | 0.982× |
| asarray | 3 elements | 59.5 | 60.5 | 0.983× |
| ascontiguousarray | 3 elements | 59.3 | 59.9 | 0.990× |
| ascontiguousarray | 1,024 elements | 59.2 | 59.6 | 0.993× |
| Array method: tobytes | 1,024 elements | 213.3 | 207.9 | 1.026× |
| Array protocol: reversed | 3 int64 elements | 205.2 | 191.1 | 1.074× |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.100× |
| Array method: tolist | 3 elements | 110.8 | 100.1 | 1.106× |
| Array method: tolist | 1,024 elements | 12,112.8 | 10,929.2 | 1.108× |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,018.6 | 58,568.6 | 1.127× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,690.6 | 46,672.6 | 1.129× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,987.7 | 51,649.3 | 1.142× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,362.6 | 37,897.1 | 1.171× |
| Arguments: asarray copy | 512 × 3, float64 | 106.3 | 90.6 | 1.173× |
| Arguments: asarray copy | 8 × 3, float64 | 99.2 | 81.3 | 1.220× |
| Array method: tolist.rows | 3 × 3 float64 | 173.4 | 135.2 | 1.283× |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.5 | 100.4 | 1.330× |
| float64 | scalar 3 | 88.0 | 61.8 | 1.424× |
| float64 | scalar 1,024 | 87.9 | 61.7 | 1.427× |
| iterable | 1,024 elements | 93.0 | 58.2 | 1.597× |
| iterable | 3 elements | 93.4 | 58.5 | 1.597× |
| frombuffer.writable | 3 elements | 147.1 | 83.4 | 1.763× |
| frombuffer.writable | 1,024 elements | 148.1 | 83.2 | 1.781× |
| Array protocol: unpickle | 1,024 int64 elements | 2,077.8 | 1,108.7 | 1.874× |
| size | 3 elements | 143.9 | 73.5 | 1.958× |
| size | 1,024 elements | 143.8 | 73.3 | 1.961× |
| ndim | 1,024 elements | 119.3 | 60.0 | 1.989× |
| ndim | 3 elements | 119.4 | 59.8 | 1.995× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,234.8 | 1,045.3 | 1.181× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 106,703.7 | 87,554.9 | 1.219× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,731.0 | 11,036.2 | 1.244× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.8 | 1,066.2 | 1.385× |
| sqrt | 1,024 elements | 595.1 | 392.0 | 1.518× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,503.3 | 7,859.7 | 1.591× |
| maximum | 1,024 elements | 493.6 | 305.6 | 1.615× |
| sqrt out | 512 elements | 420.9 | 260.4 | 1.616× |
| minimum | 1,024 elements | 493.9 | 300.6 | 1.643× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 625.0 | 1.700× |
| bitwise and | 1,024 elements | 449.8 | 245.9 | 1.829× |
| bitwise or | 1,024 elements | 452.4 | 245.9 | 1.839× |
| bitwise xor | 1,024 elements | 453.6 | 246.1 | 1.843× |
| Arguments: fmax zero out | 512 × 3, float64 | 812.5 | 433.4 | 1.875× |
| Arguments: fmin zero out | 512 × 3, float64 | 812.5 | 433.4 | 1.875× |
| add | 1,024 elements | 456.5 | 239.0 | 1.910× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 489.8 | 1.914× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 97,668.4 | 51,020.9 | 1.914× |
| true divide | 1,024 elements | 483.8 | 251.8 | 1.921× |
| divide | 1,024 elements | 484.7 | 251.8 | 1.925× |
| integer operator.bitwise and | 1,024 elements, int64 | 462.9 | 239.1 | 1.936× |
| integer operator.bitwise or | 1,024 elements, int64 | 463.5 | 239.0 | 1.939× |
| subtract | 1,024 elements | 454.8 | 233.8 | 1.946× |
| right shift | 1,024 elements | 495.2 | 254.4 | 1.947× |
| operator.xor | 1,024 elements | 470.4 | 241.4 | 1.949× |
| left shift | 1,024 elements | 462.9 | 233.9 | 1.978× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 143.3 | 136.5 | 1.050× |
| Array method: transpose | 1,024 elements | 153.1 | 129.6 | 1.181× |
| Array method: transpose | 3 elements | 154.6 | 129.9 | 1.190× |
| Array method: reshape | 3 elements | 143.4 | 115.3 | 1.243× |
| Array method: ravel | 1,024 elements | 97.5 | 71.5 | 1.364× |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.364× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,380.8 | 913.3 | 1.512× |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,128.7 | 3,235.6 | 1.585× |
| 2D tile | 48 × 64, reps (2, 3) | 5,284.5 | 3,240.6 | 1.631× |
| Array method: flatten | 1,024 elements | 347.6 | 194.0 | 1.792× |
| concatenate | 1,024 elements | 701.4 | 379.6 | 1.848× |
| Arguments: method reshape copy | 512 × 3, float64 | 594.8 | 306.2 | 1.942× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 868.5 | 445.2 | 1.951× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 868.2 | 438.2 | 1.981× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 704.2 | 527.4 | 1.335× |
| Output reuse: add | 32,768 elements, packed float64 | 8,645.1 | 5,838.8 | 1.481× |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,156.8 | 6,680.6 | 1.670× |
| Output reuse: floor | 512 × 3, float64 | 386.8 | 206.6 | 1.872× |
| Output reuse: invert | 512 × 3, int64 | 377.8 | 198.4 | 1.904× |
| Output reuse: square | 512 × 3, float64 | 386.3 | 201.0 | 1.922× |
| Output reuse: trunc | 512 × 3, float64 | 387.6 | 201.4 | 1.925× |
| Output reuse: abs | 512 × 3, float64 | 385.7 | 199.1 | 1.937× |
| Output reuse: divide | 512 × 3, float64 | 629.5 | 324.1 | 1.942× |
| Output reuse: negative | 512 × 3, float64 | 387.6 | 199.2 | 1.945× |
| Output reuse: add | 1,024 elements, packed float64 | 407.5 | 206.9 | 1.969× |
| Output reuse: rint | 512 × 3, float64 | 380.1 | 192.7 | 1.972× |
| Output reuse: fmin | 512 × 3, float64 | 765.0 | 386.5 | 1.979× |
| Output reuse: fmax | 512 × 3, float64 | 766.2 | 386.2 | 1.984× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| vector norm: ord=3, axis=0 | 512 elements | 6,244.1 | 5,531.3 | 1.129× |
| vector norm: ord=-2, axis=0 | 512 elements | 6,715.7 | 5,785.9 | 1.161× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,086.0 | 16,058.7 | 1.189× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 107,400.2 | 87,218.1 | 1.231× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,925.2 | 10,982.5 | 1.268× |
| vector norm: ord=2, axis=0 | 512 elements | 1,328.4 | 778.3 | 1.707× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,778.2 | 6,989.5 | 1.828× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,135.8 | 1,145.5 | 1.864× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,197.8 | 1,146.0 | 1.918× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,083.0 | 1.962× |
| integer operator.matmul | 1,024 elements, int64 | 832.8 | 422.4 | 1.972× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,555.7 | 3,172.2 | 1.121× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,554.5 | 2,803.8 | 1.268× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,595.6 | 2,807.5 | 1.281× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,547.1 | 2,503.4 | 1.417× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,533.9 | 3,200.4 | 1.729× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,322.1 | 1,236.2 | 1.878× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,499.6 | 2,912.9 | 1.888× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,538.1 | 2,802.2 | 1.976× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,520.4 | 2,781.7 | 1.985× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 106.3 | 91.7 | 1.160× |
| Arguments: array copy | 8 × 3, float64 | 100.8 | 81.2 | 1.243× |
| zeros | 1,024 elements | 238.1 | 172.1 | 1.383× |
| zeros | 3 elements | 125.7 | 72.0 | 1.746× |
| Array method: copy | 1,024 elements | 337.6 | 191.9 | 1.759× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,607.0 | 1,089.5 | 1.475× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,623.8 | 1,063.2 | 1.527× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,981.7 | 1,276.7 | 1.552× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,943.5 | 1,236.8 | 1.571× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,456.6 | 1,416.5 | 1.734× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,390.8 | 32,007.6 | 1.887× |
