# Benchmark triage below 2.0× NumPy

160 cases to review out of 235 below the cutoff. The performance triage ignore list covers 75.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 43 | 1.037× |
| Conversion and array protocol | 27 | 0.975× |
| Column-major elementwise | 20 | 1.259× |
| Reusable output | 17 | 0.621× |
| Sorting, search and interpolation | 17 | 0.569× |
| Reductions and linear algebra | 15 | 0.602× |
| Assembly and shape | 8 | 1.211× |
| Predicates and comparisons | 5 | 0.997× |
| Creation and copy | 4 | 1.205× |
| Broadcast elementwise | 3 | 1.888× |
| Indexing and assignment | 1 | 1.014× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,970.5 | 15,399.2 | 1.037× |
| negative | 1,024 elements | 704.2 | 592.4 | 1.189× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,690.7 | 2,218.7 | 1.213× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,311.5 | 99,212.0 | 1.223× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 121,924.5 | 89,615.8 | 1.361× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,074.8 | 11,752.5 | 1.368× |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.400× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,221.8 | 2,268.9 | 1.420× |
| sqrt | 1,024 elements | 1,144.9 | 760.3 | 1.506× |
| ceil | 1,024 elements | 712.9 | 465.2 | 1.532× |
| floor | 1,024 elements | 718.8 | 467.2 | 1.539× |
| add | 3 elements | 421.0 | 272.2 | 1.547× |
| subtract | 3 elements | 413.4 | 260.6 | 1.586× |
| sqrt out | 512 elements | 780.0 | 480.0 | 1.625× |
| multiply | 3 elements | 420.9 | 258.7 | 1.627× |
| trunc | 1,024 elements | 810.3 | 497.5 | 1.629× |
| integer absolute | 1,024 elements, int64 | 1,007.5 | 598.7 | 1.683× |
| maximum | 1,024 elements | 808.0 | 477.9 | 1.691× |
| fmin.different | 1,024 elements | 866.0 | 509.5 | 1.700× |
| integer abs | 1,024 elements, int64 | 1,038.4 | 599.9 | 1.731× |
| divide | 1,024 elements | 990.4 | 563.1 | 1.759× |
| fmax | 1,024 elements | 930.2 | 527.3 | 1.764× |
| integer minimum | 1,024 elements, int64 | 851.0 | 482.3 | 1.764× |
| fmin | 1,024 elements | 963.3 | 539.0 | 1.787× |
| integer true divide | 1,024 elements, int64 | 2,554.3 | 1,428.8 | 1.788× |
| true divide | 1,024 elements | 986.7 | 550.2 | 1.793× |
| integer divide | 1,024 elements, int64 | 2,555.1 | 1,415.2 | 1.805× |
| minimum | 1,024 elements | 888.8 | 483.2 | 1.839× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.846× |
| absolute | 1,024 elements | 708.7 | 382.2 | 1.854× |
| 3D vector addition | pre-existing rows | 455.8 | 245.6 | 1.856× |
| logical and | 1,024 elements | 1,563.1 | 840.3 | 1.860× |
| abs | 1,024 elements | 720.7 | 382.4 | 1.885× |
| 2D vector addition | pre-existing rows | 454.4 | 240.9 | 1.886× |
| integer operator.absolute | 1,024 elements, int64 | 1,102.9 | 583.3 | 1.891× |
| integer operator.true divide | 1,024 elements, int64 | 2,648.2 | 1,392.0 | 1.902× |
| integer remainder | 1,024 elements, int64 | 7,798.1 | 4,090.9 | 1.906× |
| floor divide | 3 elements | 461.6 | 241.9 | 1.908× |
| integer mod | 1,024 elements, int64 | 7,857.5 | 4,095.0 | 1.919× |
| Arguments: round decimals | 8 × 3, float64 | 2,404.0 | 1,246.3 | 1.929× |
| subtract | 1,024 elements | 772.1 | 397.8 | 1.941× |
| integer operator.remainder | 1,024 elements, int64 | 7,957.3 | 4,071.9 | 1.954× |
| 3D vector component-wise multiplication | pre-existing rows | 462.6 | 233.5 | 1.981× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ascontiguousarray | 3 elements | 90.7 | 93.0 | 0.975× |
| asarray | 3 elements | 91.0 | 93.0 | 0.978× |
| ascontiguousarray | 1,024 elements | 92.3 | 93.2 | 0.990× |
| asarray | 1,024 elements | 91.7 | 92.5 | 0.991× |
| Array method: tobytes | 3 elements | 96.1 | 93.8 | 1.025× |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.077× |
| Array method: tolist | 3 elements | 133.2 | 122.7 | 1.086× |
| Array method: tobytes | 1,024 elements | 259.4 | 238.1 | 1.089× |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,795.5 | 79,942.8 | 1.123× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,642.5 | 67,795.5 | 1.145× |
| Array method: tolist | 1,024 elements | 17,030.5 | 14,461.5 | 1.178× |
| Arguments: asarray copy | 8 × 3, float64 | 135.0 | 113.5 | 1.189× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,220.3 | 58,053.0 | 1.192× |
| Array method: tolist.rows | 3 × 3 float64 | 211.2 | 176.5 | 1.197× |
| Array protocol: reversed | 3 int64 elements | 334.7 | 278.6 | 1.201× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,554.5 | 46,197.0 | 1.203× |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.3 | 131.0 | 1.346× |
| float64 | scalar 1,024 | 139.0 | 95.0 | 1.463× |
| float64 | scalar 3 | 140.0 | 94.8 | 1.477× |
| iterable | 3 elements | 132.7 | 84.0 | 1.580× |
| iterable | 1,024 elements | 134.0 | 83.0 | 1.614× |
| size | 3 elements | 248.0 | 131.7 | 1.883× |
| size | 1,024 elements | 248.0 | 130.5 | 1.900× |
| Arguments: empty like shape | 8 × 3, float64 | 404.8 | 211.0 | 1.918× |
| isscalar | 1,024 elements | 672.8 | 345.5 | 1.947× |
| isscalar | 3 elements | 680.7 | 349.5 | 1.948× |
| frombuffer.writable | 1,024 elements | 262.0 | 131.5 | 1.992× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,611.7 | 25,113.7 | 1.259× |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 27,321.0 | 18,506.1 | 1.476× |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 21,195.3 | 13,852.2 | 1.530× |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 31,368.3 | 20,172.5 | 1.555× |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,552.7 | 13,743.1 | 1.568× |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,517.3 | 17,160.8 | 1.603× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 480.3 | 264.8 | 1.814× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 15,454.8 | 8,465.5 | 1.826× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 447.0 | 244.3 | 1.830× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 493.2 | 269.0 | 1.833× |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 42,739.3 | 23,250.0 | 1.838× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 12,194.3 | 6,620.1 | 1.842× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 486.8 | 263.2 | 1.850× |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,546.7 | 6,742.2 | 1.861× |
| Column-major output: divide | 128 × 256, float64, transposed | 15,882.3 | 8,438.0 | 1.882× |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,695.1 | 22,240.1 | 1.920× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 484.0 | 251.2 | 1.927× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 542.5 | 280.3 | 1.935× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 573.8 | 291.3 | 1.970× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 561.3 | 282.2 | 1.989× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,187.2 | 50,197.0 | 0.621× |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,233.0 | 38,804.2 | 0.805× |
| Output reuse: clip | 512 × 3, float64 | 2,873.5 | 3,048.5 | 0.943× |
| Output reuse: nanmin across rows | 512 × 64, float64 | 58,805.7 | 49,664.7 | 1.184× |
| Output reuse: trunc | 512 × 3, float64 | 752.5 | 601.0 | 1.252× |
| Output reuse: floor | 512 × 3, float64 | 755.3 | 583.5 | 1.294× |
| Output reuse: sqrt | 512 × 3, float64 | 1,627.3 | 1,242.3 | 1.310× |
| Output reuse: ceil | 512 × 3, float64 | 766.3 | 576.3 | 1.330× |
| Output reuse: nanmax across rows | 512 × 64, float64 | 59,565.2 | 40,750.2 | 1.462× |
| Output reuse: signbit | 512 × 3, float64 | 604.7 | 382.8 | 1.580× |
| Output reuse: divide | 512 × 3, float64 | 1,395.8 | 851.5 | 1.639× |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,077.8 | 578.3 | 1.864× |
| Output reuse: remainder | 512 × 3, float64 | 23,126.8 | 12,142.3 | 1.905× |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 82,937.0 | 43,225.7 | 1.919× |
| Output reuse: floor divide | 8 × 3, float64 | 942.8 | 489.0 | 1.928× |
| Output reuse: negative | 512 × 3, float64 | 764.8 | 396.0 | 1.931× |
| Output reuse: divmod | 8 × 3, float64 | 1,685.8 | 869.5 | 1.939× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,548.0 | 15,029.0 | 0.569× |
| sort | 16 × 64, finite float64, strided axis 0 | 10,541.2 | 15,345.2 | 0.687× |
| argsort | 16 × 64, finite float64, strided axis 0 | 12,096.5 | 15,187.5 | 0.796× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,334.7 | 15,448.2 | 1.122× |
| Order queries: argmin | 256 × 128 float64, reversed | 24,705.7 | 19,680.2 | 1.255× |
| sort | 16 × 64, bool, strided axis 0 | 13,652.0 | 10,394.7 | 1.313× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 8,135.0 | 5,966.5 | 1.363× |
| argsort | 16 × 64, bool, strided axis 0 | 14,840.8 | 10,439.5 | 1.422× |
| argsort | 64 × 64, bool, strided axis 0 | 27,664.5 | 17,645.2 | 1.568× |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,194.7 | 758.2 | 1.576× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 416,548.5 | 238,997.0 | 1.743× |
| sort | 256 × 64, finite float64, strided axis 0 | 462,424.8 | 261,895.8 | 1.766× |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,067.5 | 4,300.3 | 1.876× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 469,095.8 | 242,903.2 | 1.931× |
| interp.periodic | 1,024 elements | 50,615.2 | 26,157.7 | 1.935× |
| argsort | 256 × 64, finite float64, strided axis 0 | 527,437.7 | 267,390.7 | 1.973× |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 9,010.2 | 4,522.0 | 1.993× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,571.3 | 27,510.8 | 0.602× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 122,277.3 | 196,992.2 | 0.621× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 43,372.0 | 39,603.0 | 1.095× |
| vector norm: ord=3, axis=0 | 512 elements | 13,526.7 | 10,743.3 | 1.259× |
| vector norm: ord=-2, axis=0 | 512 elements | 13,557.7 | 10,730.5 | 1.263× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 121,787.7 | 88,688.7 | 1.373× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,326.3 | 11,523.7 | 1.417× |
| vector norm: ord=2, axis=0 | 512 elements | 2,565.2 | 1,750.5 | 1.465× |
| linalg.norm | 1,024 elements | 1,412.2 | 831.8 | 1.698× |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,452.3 | 1,887.9 | 1.829× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.850× |
| normalize | 1,024 elements | 2,960.2 | 1,566.0 | 1.890× |
| Array method: min | 1,024 elements | 894.3 | 472.4 | 1.893× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.950× |
| Array method: max | 1,024 elements | 883.4 | 447.6 | 1.974× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 252.3 | 208.3 | 1.211× |
| Array method: transpose | 1,024 elements | 253.8 | 204.5 | 1.241× |
| Array method: reshape | 3 elements | 214.2 | 156.7 | 1.367× |
| Array method: reshape | 1,024 elements | 215.4 | 157.2 | 1.370× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,900.0 | 1,835.0 | 1.580× |
| Array method: ravel | 1,024 elements | 150.2 | 91.0 | 1.651× |
| Array method: ravel | 3 elements | 149.9 | 90.4 | 1.658× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,656.5 | 1,379.0 | 1.926× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| isclose | 128 × 128, strided int64, broadcast column | 74,206.7 | 74,420.7 | 0.997× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,951.0 | 3,138.6 | 1.259× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,917.0 | 20,859.4 | 1.482× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 5,742.8 | 3,557.8 | 1.614× |
| isfinite | 1,024 elements | 783.2 | 410.5 | 1.908× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 8 × 3, float64 | 141.0 | 117.0 | 1.205× |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.231× |
| zeros | 1,024 elements | 325.8 | 186.2 | 1.750× |
| zeros | 3 elements | 188.3 | 103.3 | 1.823× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,378.1 | 1,789.5 | 1.888× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.3 | 1,716.4 | 1.974× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,342.6 | 1,675.0 | 1.996× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 24,302.9 | 23,965.8 | 1.014× |
