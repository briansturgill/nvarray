# Benchmark triage below 2.0× NumPy

128 cases to review out of 252 below the cutoff. The performance triage ignore list covers 124.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 35 | 1.759× |
| Conversion and array protocol | 28 | 0.974× |
| Other elementwise and scalar operations | 20 | 1.185× |
| Assembly and shape | 12 | 1.152× |
| Reversed-row elementwise | 11 | 1.801× |
| Broadcast elementwise | 10 | 1.675× |
| Creation and copy | 6 | 1.037× |
| Reusable output | 3 | 1.364× |
| Reductions and linear algebra | 2 | 1.938× |
| Indexing and assignment | 1 | 1.955× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: divide | 16 × 8, float64, transposed | 344.5 | 195.8 | 1.759× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 343.7 | 193.8 | 1.773× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 333.2 | 185.7 | 1.794× |
| Column-major output: less | 16 × 8, float64, transposed | 358.5 | 199.0 | 1.802× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.5 | 196.0 | 1.804× |
| Column-major output: equal | 16 × 8, float64, transposed | 344.0 | 187.0 | 1.840× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 342.2 | 186.0 | 1.840× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.5 | 200.7 | 1.846× |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.8 | 186.7 | 1.852× |
| Column-major output: greater | 16 × 8, float64, transposed | 345.5 | 186.5 | 1.853× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 374.0 | 201.8 | 1.853× |
| Column-major output: not equal | 16 × 8, float64, transposed | 348.3 | 187.5 | 1.858× |
| Column-major output: add | 16 × 8, float64, transposed | 354.0 | 190.2 | 1.861× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 355.5 | 190.5 | 1.866× |
| Column-major output: multiply | 16 × 8, float64, transposed | 370.0 | 198.0 | 1.869× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 313.5 | 167.7 | 1.869× |
| Column-major output: absolute | 16 × 8, float64, transposed | 323.2 | 172.3 | 1.876× |
| Column-major output: subtract | 16 × 8, float64, transposed | 369.8 | 196.3 | 1.884× |
| Column-major output: add | 16 × 8, int64, transposed | 376.5 | 199.0 | 1.892× |
| Column-major output: floor | 16 × 8, float64, transposed | 337.3 | 178.0 | 1.895× |
| Column-major output: negative | 16 × 8, float64, transposed | 330.0 | 173.5 | 1.902× |
| Column-major output: square | 16 × 8, float64, transposed | 341.5 | 179.5 | 1.903× |
| Column-major output: invert | 16 × 8, int64, transposed | 346.3 | 181.5 | 1.908× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 347.3 | 181.7 | 1.911× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 354.5 | 184.7 | 1.919× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 356.7 | 185.5 | 1.923× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 350.0 | 181.5 | 1.928× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 338.7 | 175.0 | 1.935× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 342.5 | 175.0 | 1.957× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 351.5 | 179.5 | 1.958× |
| Column-major output: logical or | 16 × 8, float64, transposed | 415.7 | 210.3 | 1.977× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 356.8 | 179.7 | 1.986× |
| Column-major output: logical not | 16 × 8, float64, transposed | 388.5 | 194.8 | 1.994× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 350.5 | 175.5 | 1.997× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 350.8 | 175.5 | 1.999× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 3 elements | 67.2 | 69.0 | 0.974× |
| asarray | 1,024 elements | 68.0 | 69.5 | 0.978× |
| ascontiguousarray | 1,024 elements | 68.3 | 69.5 | 0.983× |
| ascontiguousarray | 3 elements | 68.3 | 69.2 | 0.987× |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,315.2 | 81,111.5 | 1.039× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,670.3 | 70,716.5 | 1.042× |
| Array method: tobytes | 1,024 elements | 224.1 | 212.5 | 1.055× |
| Array method: tolist | 3 elements | 133.6 | 126.4 | 1.057× |
| Array method: tolist | 1,024 elements | 16,482.0 | 15,565.0 | 1.059× |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.077× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,289.8 | 63,579.0 | 1.106× |
| Array method: tobytes | 3 elements | 99.4 | 88.6 | 1.122× |
| Array method: tolist.rows | 3 × 3 float64 | 226.5 | 200.3 | 1.131× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,601.5 | 51,181.8 | 1.145× |
| Arguments: asarray copy | 8 × 3, float64 | 117.5 | 99.0 | 1.187× |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 117.0 | 1.191× |
| Array protocol: reversed | 3 int64 elements | 298.0 | 238.5 | 1.249× |
| float64 | scalar 1,024 | 123.0 | 82.0 | 1.500× |
| float64 | scalar 3 | 129.8 | 83.0 | 1.564× |
| iterable | 1,024 elements | 114.0 | 69.8 | 1.633× |
| iterable | 3 elements | 113.5 | 68.8 | 1.650× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.864× |
| frombuffer.writable | 1,024 elements | 191.5 | 102.5 | 1.868× |
| frombuffer.writable | 3 elements | 191.5 | 102.5 | 1.868× |
| Array protocol: unpickle | 1,024 int64 elements | 2,819.5 | 1,475.6 | 1.911× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.7 | 181.5 | 1.971× |
| Arguments: empty like shape | 8 × 3, float64 | 315.5 | 159.0 | 1.984× |
| Array method: tolistoftuples | 3 × 3 float64 | 375.5 | 188.7 | 1.990× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,232.9 | 1,040.6 | 1.185× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.8 | 1,061.9 | 1.318× |
| true divide | 1,024 elements | 509.7 | 384.9 | 1.324× |
| in-place power | 3 elements | 600.0 | 400.0 | 1.500× |
| sqrt out | 512 elements | 490.0 | 300.0 | 1.633× |
| sqrt | 1,024 elements | 675.9 | 412.1 | 1.640× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.800× |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 550.0 | 1.818× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.875× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.889× |
| degrees | 3 elements | 233.1 | 121.6 | 1.917× |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.933× |
| fmax | 1,024 elements | 487.5 | 251.5 | 1.938× |
| radians | 3 elements | 245.1 | 126.4 | 1.939× |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.941× |
| deg2rad | 3 elements | 244.2 | 125.3 | 1.949× |
| integer multiply | 1,024 elements, int64 | 664.3 | 340.6 | 1.950× |
| fmin | 1,024 elements | 474.7 | 240.3 | 1.975× |
| rad2deg | 3 elements | 245.9 | 123.7 | 1.988× |
| integer subtract | 1,024 elements, int64 | 521.7 | 261.7 | 1.994× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 185.2 | 160.8 | 1.152× |
| Array method: transpose | 3 elements | 191.8 | 166.2 | 1.154× |
| Array method: transpose | 1,024 elements | 186.5 | 161.0 | 1.158× |
| Array method: ravel | 1,024 elements | 117.7 | 97.3 | 1.210× |
| Array method: ravel | 3 elements | 118.3 | 96.7 | 1.223× |
| Array method: reshape | 3 elements | 192.3 | 139.3 | 1.380× |
| Array method: flatten | 3 elements | 184.3 | 103.4 | 1.782× |
| Array method: flatten | 1,024 elements | 349.9 | 191.6 | 1.826× |
| concatenate | 1,024 elements | 746.0 | 401.2 | 1.859× |
| concatenate | 3 elements | 413.0 | 209.0 | 1.976× |
| squeeze | 1 × 16 × 64 | 246.5 | 123.5 | 1.996× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,640.5 | 820.5 | 1.999× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,779.7 | 987.9 | 1.801× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 565.6 | 1.856× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,717.2 | 906.3 | 1.895× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 993.4 | 517.2 | 1.921× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,749.6 | 898.4 | 1.947× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 699.2 | 357.0 | 1.959× |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 694.1 | 353.9 | 1.961× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,725.0 | 878.9 | 1.963× |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 679.7 | 343.7 | 1.978× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 707.4 | 357.0 | 1.982× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 720.3 | 363.3 | 1.983× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,391.0 | 5,607.8 | 1.675× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,035.5 | 5,343.7 | 1.691× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,094.9 | 5,338.7 | 1.704× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,214.4 | 5,259.4 | 1.752× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,909.0 | 5,083.2 | 1.753× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,397.6 | 5,320.7 | 1.766× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,322.2 | 4,888.7 | 1.907× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,271.5 | 4,833.2 | 1.918× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,417.9 | 4,885.5 | 1.928× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,466.4 | 4,882.0 | 1.939× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.037× |
| Arguments: array copy | 8 × 3, float64 | 118.0 | 99.8 | 1.182× |
| zeros | 1,024 elements | 229.8 | 174.9 | 1.314× |
| zeros | 3 elements | 150.3 | 90.2 | 1.666× |
| Array method: copy | 3 elements | 176.7 | 101.6 | 1.739× |
| Array method: copy | 1,024 elements | 341.3 | 191.9 | 1.779× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 773.5 | 567.2 | 1.364× |
| Output reuse: trunc | 512 × 3, float64 | 394.7 | 202.3 | 1.951× |
| Output reuse: divmod | 8 × 3, float64 | 706.8 | 356.0 | 1.985× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.938× |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,383.0 | 8,250.8 | 1.986× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,844.0 | 2,478.0 | 1.955× |
