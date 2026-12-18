# Benchmark triage below 2.0× NumPy

187 cases to review out of 314 below the cutoff. The performance triage ignore list covers 127.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 46 | 1.170× |
| Column-major elementwise | 37 | 1.754× |
| Conversion and array protocol | 30 | 0.972× |
| Assembly and shape | 23 | 1.109× |
| Reversed-row elementwise | 13 | 1.737× |
| Broadcast elementwise | 11 | 1.650× |
| Predicates and comparisons | 9 | 1.864× |
| Creation and copy | 7 | 1.072× |
| Reductions and linear algebra | 6 | 1.879× |
| Reusable output | 4 | 1.354× |
| Sorting, search and interpolation | 1 | 1.894× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,219.0 | 1,042.1 | 1.170× |
| in-place power | 3 elements | 500.0 | 400.0 | 1.250× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,388.3 | 1,064.7 | 1.304× |
| sqrt | 1,024 elements | 633.6 | 405.1 | 1.564× |
| sqrt out | 512 elements | 490.0 | 310.0 | 1.581× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 799.9 | 1.750× |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.765× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.800× |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.800× |
| bitwise xor | 1,024 elements | 481.6 | 265.6 | 1.813× |
| integer subtract | 1,024 elements, int64 | 477.0 | 262.5 | 1.817× |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 550.0 | 1.818× |
| deg2rad | 3 elements | 217.9 | 119.5 | 1.823× |
| radians | 3 elements | 217.3 | 118.8 | 1.829× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.833× |
| integer multiply | 1,024 elements, int64 | 657.1 | 355.7 | 1.847× |
| bitwise and | 1,024 elements | 486.5 | 262.7 | 1.852× |
| hypot | 3 elements | 244.0 | 131.6 | 1.854× |
| divide | 1,024 elements | 475.1 | 256.2 | 1.854× |
| degrees | 3 elements | 219.4 | 118.3 | 1.855× |
| integer floor divide | 3 elements, int64 | 243.6 | 130.1 | 1.872× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.875× |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.875× |
| true divide | 1,024 elements | 477.6 | 254.4 | 1.877× |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.880× |
| integer minimum | 1,024 elements, int64 | 471.6 | 250.4 | 1.883× |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.891× |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.891× |
| integer operator.power | 3 elements, int64 | 264.0 | 139.1 | 1.898× |
| bitwise or | 1,024 elements | 481.0 | 252.7 | 1.903× |
| integer operator.bitwise and | 1,024 elements, int64 | 498.3 | 260.7 | 1.911× |
| operator.xor | 1,024 elements | 503.8 | 263.0 | 1.916× |
| add | 1,024 elements | 443.3 | 229.9 | 1.928× |
| rad2deg | 3 elements | 226.8 | 117.6 | 1.929× |
| minimum | 1,024 elements | 448.7 | 232.3 | 1.932× |
| integer negative | 1,024 elements, int64 | 375.9 | 192.2 | 1.956× |
| Arguments: round decimals | 8 × 3, float64 | 1,441.7 | 736.0 | 1.959× |
| integer operator.subtract | 1,024 elements, int64 | 503.7 | 256.6 | 1.963× |
| integer operator.bitwise or | 1,024 elements, int64 | 508.3 | 258.6 | 1.966× |
| integer maximum | 1,024 elements, int64 | 466.2 | 236.5 | 1.971× |
| integer operator.multiply | 1,024 elements, int64 | 695.0 | 352.0 | 1.974× |
| Arguments: divmod partial out | 8 × 3, float64 | 881.5 | 446.0 | 1.976× |
| logical and | 3 elements | 245.8 | 124.2 | 1.979× |
| multiply | 1,024 elements | 442.3 | 222.6 | 1.987× |
| operator.divmod | 3 elements | 573.8 | 288.3 | 1.990× |
| integer remainder | 3 elements, int64 | 258.0 | 129.1 | 1.998× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: square | 16 × 8, float64, column-major input and output | 328.3 | 187.2 | 1.754× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 324.0 | 184.2 | 1.759× |
| Column-major output: divide | 16 × 8, float64, transposed | 363.0 | 205.0 | 1.771× |
| Column-major output: greater | 16 × 8, float64, transposed | 342.7 | 188.7 | 1.816× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 355.0 | 195.2 | 1.819× |
| Column-major output: less equal | 16 × 8, float64, transposed | 343.0 | 187.7 | 1.827× |
| Column-major output: less | 16 × 8, float64, transposed | 360.0 | 197.0 | 1.827× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 328.7 | 179.3 | 1.833× |
| Column-major output: equal | 16 × 8, float64, transposed | 363.3 | 197.5 | 1.839× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 327.2 | 177.0 | 1.849× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 358.0 | 193.5 | 1.850× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 310.3 | 167.3 | 1.855× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.2 | 199.5 | 1.856× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.0 | 197.0 | 1.858× |
| Column-major output: square | 16 × 8, float64, transposed | 327.0 | 175.5 | 1.863× |
| Column-major output: add | 16 × 8, float64, transposed | 352.0 | 188.5 | 1.867× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 333.5 | 178.0 | 1.874× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 356.0 | 190.0 | 1.874× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 373.0 | 199.0 | 1.874× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 360.2 | 191.5 | 1.881× |
| Column-major output: add | 16 × 8, int64, transposed | 381.0 | 202.3 | 1.883× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 363.5 | 192.8 | 1.885× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 377.0 | 199.7 | 1.888× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 360.2 | 190.2 | 1.894× |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.2 | 195.3 | 1.896× |
| Column-major output: invert | 16 × 8, int64, transposed | 343.2 | 180.3 | 1.903× |
| Column-major output: multiply | 16 × 8, float64, transposed | 373.0 | 195.8 | 1.905× |
| Column-major output: negative | 16 × 8, float64, transposed | 327.8 | 171.8 | 1.908× |
| Column-major output: not equal | 16 × 8, float64, transposed | 361.0 | 189.0 | 1.910× |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.0 | 173.3 | 1.916× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 355.2 | 184.8 | 1.922× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 360.5 | 187.5 | 1.923× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 372.2 | 189.5 | 1.964× |
| Column-major output: floor | 16 × 8, float64, transposed | 354.0 | 179.7 | 1.970× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 356.5 | 179.3 | 1.988× |
| Column-major output: logical or | 16 × 8, float64, transposed | 416.0 | 209.0 | 1.990× |
| Column-major output: logical and | 16 × 8, float64, transposed | 413.3 | 207.0 | 1.997× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ascontiguousarray | 3 elements | 68.8 | 70.8 | 0.972× |
| asarray | 3 elements | 69.5 | 71.3 | 0.975× |
| asarray | 1,024 elements | 69.5 | 71.0 | 0.979× |
| ascontiguousarray | 1,024 elements | 69.5 | 71.0 | 0.979× |
| Array method: tolist | 3 elements | 134.0 | 133.1 | 1.007× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,512.2 | 75,242.0 | 1.043× |
| Array method: tolist | 1,024 elements | 16,826.0 | 15,909.0 | 1.058× |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,152.0 | 84,658.2 | 1.065× |
| Array method: tobytes | 1,024 elements | 232.9 | 218.3 | 1.067× |
| Array protocol: reversed | 3 int64 elements | 268.1 | 249.1 | 1.076× |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.077× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,852.0 | 67,481.5 | 1.109× |
| Array method: tobytes | 3 elements | 101.9 | 91.6 | 1.112× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,750.2 | 53,281.0 | 1.121× |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 200.5 | 1.135× |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 98.0 | 1.138× |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 117.2 | 1.189× |
| float64 | scalar 3 | 129.3 | 85.0 | 1.521× |
| float64 | scalar 1,024 | 128.5 | 84.3 | 1.524× |
| iterable | 3 elements | 112.8 | 67.8 | 1.664× |
| iterable | 1,024 elements | 114.2 | 67.5 | 1.692× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.696× |
| Arguments: empty like shape | 8 × 3, float64 | 290.8 | 168.5 | 1.726× |
| frombuffer.writable | 3 elements | 200.0 | 107.8 | 1.855× |
| frombuffer.writable | 1,024 elements | 203.0 | 108.5 | 1.871× |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 308.8 | 163.5 | 1.889× |
| Array method: tolistoftuples | 3 × 3 float64 | 392.7 | 205.5 | 1.911× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.5 | 188.0 | 1.934× |
| Arguments: asarray dtype | 8 × 3, float64 | 322.7 | 166.5 | 1.938× |
| Array protocol: unpickle | 1,024 int64 elements | 2,826.7 | 1,455.7 | 1.942× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 196.0 | 176.8 | 1.109× |
| Array method: reshape | 1,024 elements | 167.5 | 149.9 | 1.117× |
| Array method: transpose | 1,024 elements | 199.2 | 173.0 | 1.151× |
| Array method: ravel | 3 elements | 114.6 | 96.5 | 1.188× |
| Array method: ravel | 1,024 elements | 123.2 | 97.1 | 1.269× |
| Array method: reshape | 3 elements | 177.3 | 129.9 | 1.365× |
| Array method: flatten | 3 elements | 187.7 | 110.5 | 1.699× |
| Arguments: concatenate dtype | 8 × 3, float64 | 516.3 | 286.8 | 1.800× |
| concatenate | 1,024 elements | 775.3 | 412.8 | 1.878× |
| Arguments: concatenate axis | 8 × 3, float64 | 502.7 | 265.0 | 1.897× |
| Array method: flatten | 1,024 elements | 367.9 | 192.7 | 1.909× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 493.0 | 255.5 | 1.930× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 444.5 | 229.0 | 1.941× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 855.5 | 440.5 | 1.942× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 464.8 | 239.2 | 1.943× |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.955× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 447.7 | 228.5 | 1.959× |
| concatenate | 3 elements | 429.2 | 218.7 | 1.963× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,586.8 | 808.5 | 1.963× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 463.8 | 234.5 | 1.978× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 485.8 | 244.5 | 1.987× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 465.0 | 233.5 | 1.991× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 507.0 | 254.5 | 1.992× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 984.0 | 566.4 | 1.737× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 990.2 | 545.7 | 1.815× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,584.4 | 862.5 | 1.837× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,664.5 | 901.6 | 1.846× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 666.0 | 355.5 | 1.873× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 672.7 | 358.6 | 1.876× |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,670.3 | 887.5 | 1.882× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,672.3 | 883.6 | 1.893× |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 680.1 | 356.2 | 1.909× |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 645.3 | 334.4 | 1.930× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 701.2 | 362.5 | 1.934× |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 656.2 | 337.5 | 1.944× |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.5 | 355.5 | 1.985× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,108.2 | 5,519.1 | 1.650× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,920.7 | 5,340.6 | 1.670× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,077.7 | 5,353.9 | 1.696× |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,293.0 | 5,333.2 | 1.742× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,162.5 | 5,199.2 | 1.762× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,831.2 | 4,977.7 | 1.774× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,692.2 | 5,148.4 | 1.883× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,235.9 | 4,888.3 | 1.889× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,451.6 | 4,959.8 | 1.906× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,710.2 | 5,087.9 | 1.908× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 689.8 | 351.2 | 1.964× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| integer less equal | 1,024 elements, int64 | 405.4 | 217.5 | 1.864× |
| less equal | 1,024 elements | 411.9 | 216.0 | 1.907× |
| equal | 1,024 elements | 416.0 | 217.4 | 1.914× |
| integer less | 1,024 elements, int64 | 406.6 | 207.8 | 1.957× |
| integer greater equal | 1,024 elements, int64 | 408.8 | 206.6 | 1.979× |
| integer greater | 1,024 elements, int64 | 428.8 | 216.5 | 1.981× |
| isnan | 1,024 elements | 387.3 | 195.5 | 1.981× |
| less | 1,024 elements | 412.8 | 207.5 | 1.989× |
| greater equal | 1,024 elements | 415.1 | 208.3 | 1.993× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 8 × 3, float64 | 111.5 | 104.0 | 1.072× |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.077× |
| zeros | 1,024 elements | 238.7 | 167.0 | 1.429× |
| zeros | 3 elements | 135.9 | 89.7 | 1.515× |
| Array method: copy | 3 elements | 176.5 | 107.3 | 1.645× |
| Array method: copy | 1,024 elements | 356.1 | 189.8 | 1.876× |
| array | 3 elements | 218.1 | 109.7 | 1.988× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,650.0 | 1.879× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.882× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.912× |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.938× |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 625.3 | 318.0 | 1.966× |
| vector norm: ord=2, axis=0 | 512 elements | 1,438.8 | 725.5 | 1.983× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 731.5 | 540.3 | 1.354× |
| Output reuse: abs | 512 × 3, float64 | 420.5 | 220.5 | 1.907× |
| Output reuse: isfinite | 512 × 3, float64 | 363.7 | 184.2 | 1.974× |
| Output reuse: divmod | 8 × 3, float64 | 745.3 | 375.0 | 1.987× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: bincount weights | 8 elements | 349.5 | 184.5 | 1.894× |
