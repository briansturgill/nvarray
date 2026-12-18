# Benchmark triage below 2.0× NumPy

141 cases to review out of 257 below the cutoff. The performance triage ignore list covers 116.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 30 | 1.240× |
| Other elementwise and scalar operations | 28 | 1.186× |
| Conversion and array protocol | 27 | 0.969× |
| Assembly and shape | 13 | 1.060× |
| Reductions and linear algebra | 12 | 1.140× |
| Reusable output | 12 | 1.338× |
| Predicates and comparisons | 9 | 1.133× |
| Creation and copy | 5 | 1.182× |
| Reversed-row elementwise | 2 | 1.470× |
| Sorting, search and interpolation | 2 | 1.887× |
| Indexing and assignment | 1 | 1.729× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,264.0 | 4,243.6 | 1.240× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,264.5 | 5,958.5 | 1.387× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,318.9 | 5,904.8 | 1.409× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,798.5 | 7,652.5 | 1.411× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,883.7 | 4,162.5 | 1.414× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,931.6 | 4,163.3 | 1.425× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,420.6 | 5,890.6 | 1.429× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,924.2 | 4,121.1 | 1.438× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,974.7 | 7,616.2 | 1.441× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,537.6 | 5,911.3 | 1.444× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,996.9 | 4,143.5 | 1.447× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,574.7 | 5,912.4 | 1.450× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,679.7 | 5,921.5 | 1.466× |
| Column-major output: invert | 128 × 256, int64, transposed | 6,102.0 | 4,161.6 | 1.466× |
| Column-major output: floor | 128 × 256, float64, transposed | 6,073.4 | 4,138.4 | 1.468× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,661.4 | 5,900.7 | 1.468× |
| Column-major output: square | 128 × 256, float64, transposed | 6,112.0 | 4,161.3 | 1.469× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,668.7 | 5,900.6 | 1.469× |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,108.1 | 4,141.8 | 1.475× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,670.8 | 5,875.4 | 1.476× |
| Column-major output: add | 128 × 256, int64, transposed | 8,798.2 | 5,921.0 | 1.486× |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,842.4 | 5,945.5 | 1.487× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,782.6 | 5,891.7 | 1.491× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,166.0 | 4,130.0 | 1.493× |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,853.1 | 5,912.7 | 1.497× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,855.3 | 5,910.4 | 1.498× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,789.7 | 5,839.7 | 1.505× |
| Column-major output: add | 128 × 256, float64, transposed | 8,890.7 | 5,884.3 | 1.511× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 289.9 | 149.7 | 1.937× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 289.7 | 148.4 | 1.952× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.8 | 1,052.0 | 1.186× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,098.6 | 89,136.8 | 1.213× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,891.7 | 11,138.2 | 1.247× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.8 | 1,075.3 | 1.375× |
| sqrt | 1,024 elements | 597.2 | 389.8 | 1.532× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,633.6 | 7,881.4 | 1.603× |
| sqrt out | 512 elements | 420.9 | 262.5 | 1.603× |
| maximum | 1,024 elements | 496.1 | 305.7 | 1.623× |
| minimum | 1,024 elements | 496.8 | 300.2 | 1.655× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 625.0 | 1.700× |
| bitwise or | 1,024 elements | 449.7 | 246.0 | 1.828× |
| bitwise xor | 1,024 elements | 450.7 | 245.9 | 1.833× |
| bitwise and | 1,024 elements | 451.5 | 246.1 | 1.835× |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 435.5 | 1.885× |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 433.4 | 1.894× |
| add | 1,024 elements | 457.6 | 240.1 | 1.906× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,077.6 | 51,440.9 | 1.907× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.916× |
| divide | 1,024 elements | 482.9 | 251.6 | 1.919× |
| right shift | 1,024 elements | 490.0 | 254.5 | 1.925× |
| true divide | 1,024 elements | 484.9 | 251.6 | 1.927× |
| integer operator.bitwise or | 1,024 elements, int64 | 465.4 | 241.4 | 1.928× |
| integer operator.bitwise and | 1,024 elements, int64 | 467.4 | 241.4 | 1.936× |
| operator.xor | 1,024 elements | 467.8 | 241.4 | 1.938× |
| subtract | 1,024 elements | 456.0 | 234.7 | 1.943× |
| left shift | 1,024 elements | 459.6 | 233.8 | 1.966× |
| integer absolute | 1,024 elements, int64 | 406.2 | 204.4 | 1.987× |
| operator.right shift | 1,024 elements | 503.3 | 251.9 | 1.998× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 59.6 | 61.5 | 0.969× |
| asarray | 3 elements | 59.7 | 61.0 | 0.979× |
| ascontiguousarray | 3 elements | 59.6 | 60.4 | 0.987× |
| ascontiguousarray | 1,024 elements | 59.7 | 60.1 | 0.993× |
| Array method: tobytes | 1,024 elements | 215.5 | 208.4 | 1.034× |
| Array protocol: reversed | 3 int64 elements | 206.8 | 190.4 | 1.086× |
| Array method: tobytes | 3 elements | 83.6 | 76.3 | 1.096× |
| Array method: tolist | 1,024 elements | 12,734.2 | 11,524.8 | 1.105× |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.105× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,890.8 | 46,022.1 | 1.128× |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,323.9 | 57,880.9 | 1.129× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,760.6 | 52,498.2 | 1.138× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,446.0 | 38,000.0 | 1.170× |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.181× |
| Arguments: asarray copy | 8 × 3, float64 | 100.4 | 83.8 | 1.198× |
| Array method: tolist.rows | 3 × 3 float64 | 172.9 | 134.1 | 1.289× |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 99.7 | 1.321× |
| float64 | scalar 3 | 86.4 | 61.9 | 1.396× |
| float64 | scalar 1,024 | 86.3 | 61.6 | 1.401× |
| iterable | 3 elements | 93.5 | 58.6 | 1.596× |
| iterable | 1,024 elements | 93.7 | 58.1 | 1.613× |
| frombuffer.writable | 1,024 elements | 147.7 | 84.6 | 1.746× |
| frombuffer.writable | 3 elements | 146.6 | 83.7 | 1.751× |
| Array protocol: unpickle | 1,024 int64 elements | 2,039.2 | 1,095.1 | 1.862× |
| size | 1,024 elements | 144.9 | 74.4 | 1.948× |
| size | 3 elements | 145.3 | 74.1 | 1.961× |
| ndim | 1,024 elements | 122.1 | 61.8 | 1.976× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 144.0 | 135.9 | 1.060× |
| Array method: transpose | 1,024 elements | 151.4 | 129.8 | 1.166× |
| Array method: transpose | 3 elements | 154.8 | 130.6 | 1.185× |
| Array method: reshape | 3 elements | 143.8 | 114.7 | 1.254× |
| Array method: ravel | 1,024 elements | 97.8 | 71.5 | 1.368× |
| Array method: ravel | 3 elements | 97.8 | 71.5 | 1.368× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,393.6 | 922.9 | 1.510× |
| 2D tile | 48 × 64, reps (2, 3) | 5,380.0 | 3,263.9 | 1.648× |
| Array method: flatten | 1,024 elements | 341.3 | 196.5 | 1.737× |
| concatenate | 1,024 elements | 700.3 | 389.0 | 1.800× |
| Arguments: method reshape copy | 512 × 3, float64 | 572.9 | 308.3 | 1.858× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 865.2 | 439.7 | 1.968× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 871.5 | 439.2 | 1.984× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| vector norm: ord=3, axis=0 | 512 elements | 6,262.5 | 5,493.5 | 1.140× |
| vector norm: ord=-2, axis=0 | 512 elements | 6,720.4 | 5,814.0 | 1.156× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,620.0 | 88,754.3 | 1.224× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,061.6 | 15,457.6 | 1.233× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,072.5 | 11,084.6 | 1.270× |
| vector norm: ord=2, axis=0 | 512 elements | 1,316.6 | 778.4 | 1.691× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,956.6 | 7,055.1 | 1.836× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,166.0 | 1.895× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.925× |
| integer operator.matmul | 1,024 elements, int64 | 841.9 | 430.8 | 1.954× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,083.5 | 1.980× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,104.5 | 2.000× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 712.1 | 532.2 | 1.338× |
| Output reuse: add | 32,768 elements, packed float64 | 8,638.2 | 5,881.6 | 1.469× |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,316.1 | 6,726.1 | 1.682× |
| Output reuse: trunc | 512 × 3, float64 | 391.8 | 215.4 | 1.819× |
| Output reuse: floor | 512 × 3, float64 | 391.6 | 209.0 | 1.874× |
| Output reuse: abs | 512 × 3, float64 | 392.4 | 205.0 | 1.914× |
| Output reuse: invert | 512 × 3, int64 | 385.8 | 199.4 | 1.935× |
| Output reuse: square | 512 × 3, float64 | 392.3 | 201.0 | 1.952× |
| Output reuse: negative | 512 × 3, float64 | 394.8 | 201.1 | 1.963× |
| Output reuse: add | 1,024 elements, packed float64 | 409.3 | 207.7 | 1.971× |
| Output reuse: fmin | 512 × 3, float64 | 770.5 | 387.7 | 1.987× |
| Output reuse: fmax | 512 × 3, float64 | 773.6 | 388.1 | 1.993× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,559.2 | 3,140.5 | 1.133× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,558.3 | 2,790.8 | 1.275× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,560.4 | 2,785.0 | 1.278× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,549.5 | 2,427.7 | 1.462× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,545.9 | 3,287.6 | 1.687× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,528.5 | 2,941.1 | 1.880× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,348.4 | 1,237.4 | 1.898× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,543.9 | 2,827.5 | 1.961× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,554.5 | 2,817.6 | 1.971× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.182× |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 83.2 | 1.225× |
| zeros | 1,024 elements | 241.7 | 171.9 | 1.406× |
| zeros | 3 elements | 126.0 | 72.3 | 1.743× |
| Array method: copy | 1,024 elements | 337.2 | 188.4 | 1.790× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,628.4 | 1,107.7 | 1.470× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,653.5 | 1,089.5 | 1.518× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,958.4 | 32,309.9 | 1.887× |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 828.3 | 415.0 | 1.996× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,486.5 | 1,438.1 | 1.729× |
