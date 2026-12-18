# Benchmark triage below 2.0× NumPy

154 cases to review out of 280 below the cutoff. The performance triage ignore list covers 126.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 36 | 1.732× |
| Other elementwise and scalar operations | 33 | 1.164× |
| Conversion and array protocol | 30 | 0.967× |
| Assembly and shape | 18 | 1.092× |
| Reversed-row elementwise | 15 | 1.757× |
| Broadcast elementwise | 10 | 1.651× |
| Creation and copy | 7 | 1.037× |
| Reusable output | 2 | 1.408× |
| Indexing and assignment | 1 | 1.923× |
| Predicates and comparisons | 1 | 1.981× |
| Sorting, search and interpolation | 1 | 1.932× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 327.0 | 188.8 | 1.732× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 323.6 | 186.6 | 1.734× |
| Column-major output: divide | 16 × 8, float64, transposed | 360.1 | 203.2 | 1.773× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 350.9 | 196.0 | 1.790× |
| Column-major output: less equal | 16 × 8, float64, transposed | 360.2 | 200.3 | 1.798× |
| Column-major output: equal | 16 × 8, float64, transposed | 350.6 | 193.2 | 1.815× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.2 | 202.5 | 1.833× |
| Column-major output: less | 16 × 8, float64, transposed | 368.6 | 201.0 | 1.834× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.4 | 198.5 | 1.841× |
| Column-major output: not equal | 16 × 8, float64, transposed | 364.1 | 197.6 | 1.843× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 342.9 | 185.9 | 1.844× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 318.4 | 172.3 | 1.848× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 317.4 | 171.8 | 1.848× |
| Column-major output: greater | 16 × 8, float64, transposed | 364.0 | 196.8 | 1.849× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 374.5 | 201.5 | 1.859× |
| Column-major output: square | 16 × 8, float64, transposed | 332.1 | 178.7 | 1.859× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 327.8 | 176.1 | 1.862× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 316.6 | 169.1 | 1.872× |
| Column-major output: add | 16 × 8, int64, transposed | 372.5 | 198.5 | 1.877× |
| Column-major output: negative | 16 × 8, float64, transposed | 334.2 | 177.9 | 1.879× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 354.6 | 188.4 | 1.882× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 364.9 | 193.8 | 1.883× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.1 | 202.8 | 1.884× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 346.3 | 183.7 | 1.885× |
| Column-major output: add | 16 × 8, float64, transposed | 356.1 | 188.3 | 1.890× |
| Column-major output: subtract | 16 × 8, float64, transposed | 365.8 | 192.0 | 1.905× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 353.0 | 184.8 | 1.911× |
| Column-major output: multiply | 16 × 8, float64, transposed | 378.3 | 197.2 | 1.918× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 348.9 | 181.8 | 1.919× |
| Column-major output: invert | 16 × 8, int64, transposed | 351.9 | 182.4 | 1.929× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 352.4 | 181.8 | 1.939× |
| Column-major output: absolute | 16 × 8, float64, transposed | 345.0 | 176.7 | 1.953× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 368.5 | 188.5 | 1.955× |
| Column-major output: floor | 16 × 8, float64, transposed | 348.2 | 178.1 | 1.955× |
| Column-major output: logical not | 16 × 8, float64, transposed | 388.0 | 195.8 | 1.982× |
| Column-major output: logical and | 16 × 8, float64, transposed | 416.9 | 208.9 | 1.995× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,241.5 | 1,066.8 | 1.164× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,430.7 | 1,091.2 | 1.311× |
| in-place power | 3 elements | 600.0 | 400.0 | 1.500× |
| sqrt | 1,024 elements | 653.5 | 398.0 | 1.642× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 825.0 | 500.0 | 1.650× |
| sqrt out | 512 elements | 485.0 | 290.0 | 1.672× |
| where(condition): 1d | 8 elements | 315.0 | 180.0 | 1.750× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 800.0 | 1.812× |
| radians | 3 elements | 226.2 | 124.7 | 1.814× |
| sqrt out | 8 elements | 282.5 | 155.0 | 1.823× |
| deg2rad | 3 elements | 222.4 | 121.8 | 1.826× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 875.0 | 1.829× |
| integer subtract | 1,024 elements, int64 | 492.1 | 266.2 | 1.848× |
| rad2deg | 3 elements | 227.4 | 121.3 | 1.874× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,125.0 | 600.0 | 1.875× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.875× |
| degrees | 3 elements | 226.6 | 120.8 | 1.875× |
| divide | 1,024 elements | 483.2 | 257.0 | 1.880× |
| integer floor divide | 3 elements, int64 | 246.4 | 130.2 | 1.894× |
| true divide | 1,024 elements | 496.1 | 261.5 | 1.897× |
| integer multiply | 1,024 elements, int64 | 652.2 | 339.9 | 1.919× |
| integer maximum | 1,024 elements, int64 | 467.2 | 241.8 | 1.932× |
| integer minimum | 1,024 elements, int64 | 485.6 | 251.3 | 1.932× |
| where(condition): 2d | 8 × 2 | 495.0 | 255.0 | 1.941× |
| integer operator.power | 3 elements, int64 | 271.2 | 139.3 | 1.946× |
| bitwise xor | 1,024 elements | 508.4 | 260.6 | 1.951× |
| Arguments: divmod partial out | 8 × 3, float64 | 864.9 | 441.6 | 1.958× |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,225.0 | 1.959× |
| integer mod | 3 elements, int64 | 247.0 | 125.4 | 1.970× |
| integer operator.multiply | 1,024 elements, int64 | 685.6 | 347.9 | 1.971× |
| integer remainder | 3 elements, int64 | 248.1 | 125.3 | 1.979× |
| Arguments: fmin zero out | 512 × 3, float64 | 875.0 | 440.0 | 1.989× |
| Arguments: round decimals | 8 × 3, float64 | 1,455.2 | 729.1 | 1.996× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 71.2 | 73.7 | 0.967× |
| ascontiguousarray | 3 elements | 70.1 | 71.5 | 0.980× |
| ascontiguousarray | 1,024 elements | 70.5 | 71.2 | 0.989× |
| asarray | 3 elements | 80.0 | 80.8 | 0.991× |
| Array method: tolist | 3 elements | 133.6 | 132.9 | 1.005× |
| Array method: tolist | 1,024 elements | 16,448.8 | 15,852.5 | 1.038× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,910.6 | 74,539.2 | 1.045× |
| Array method: tobytes | 1,024 elements | 220.6 | 210.3 | 1.049× |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,085.3 | 86,096.9 | 1.058× |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 135.0 | 1.074× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,299.5 | 66,877.8 | 1.096× |
| Array method: tobytes | 3 elements | 96.7 | 87.2 | 1.109× |
| Array method: tolist.rows | 3 × 3 float64 | 228.2 | 202.9 | 1.125× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,433.9 | 51,640.9 | 1.132× |
| Arguments: asarray copy | 8 × 3, float64 | 119.0 | 104.0 | 1.144× |
| Array protocol: reversed | 3 int64 elements | 283.6 | 244.5 | 1.160× |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.1 | 123.2 | 1.169× |
| float64 | scalar 1,024 | 125.9 | 83.0 | 1.517× |
| float64 | scalar 3 | 130.3 | 85.7 | 1.522× |
| iterable | 3 elements | 120.2 | 72.1 | 1.668× |
| iterable | 1,024 elements | 119.8 | 71.8 | 1.669× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 217.5 | 1.816× |
| frombuffer.writable | 3 elements | 189.8 | 104.0 | 1.825× |
| Array protocol: unpickle | 1,024 int64 elements | 2,882.2 | 1,573.5 | 1.832× |
| Arguments: empty like shape | 8 × 3, float64 | 295.8 | 160.6 | 1.842× |
| frombuffer.writable | 1,024 elements | 192.3 | 103.7 | 1.855× |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 192.5 | 1.870× |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 351.4 | 183.5 | 1.915× |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 317.5 | 162.2 | 1.957× |
| Array method: tolistoftuples | 3 × 3 float64 | 392.8 | 198.3 | 1.980× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 173.6 | 159.0 | 1.092× |
| Array method: transpose | 3 elements | 189.4 | 166.7 | 1.136× |
| Array method: transpose | 1,024 elements | 185.5 | 161.3 | 1.150× |
| Array method: ravel | 3 elements | 116.8 | 95.3 | 1.224× |
| Array method: reshape | 3 elements | 169.4 | 133.8 | 1.266× |
| Array method: ravel | 1,024 elements | 119.6 | 92.7 | 1.291× |
| Array method: flatten | 3 elements | 181.1 | 104.6 | 1.732× |
| Array method: flatten | 1,024 elements | 348.4 | 193.3 | 1.802× |
| concatenate | 1,024 elements | 785.0 | 416.6 | 1.884× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 500.8 | 262.8 | 1.906× |
| Arguments: concatenate dtype | 8 × 3, float64 | 542.0 | 282.1 | 1.921× |
| Arguments: method reshape copy | 512 × 3, float64 | 645.0 | 335.0 | 1.925× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 518.6 | 266.8 | 1.944× |
| concatenate | 3 elements | 431.4 | 221.6 | 1.947× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 883.5 | 453.4 | 1.949× |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 513.1 | 261.2 | 1.964× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 469.1 | 237.5 | 1.975× |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 468.4 | 235.2 | 1.992× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 979.3 | 557.2 | 1.757× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,574.4 | 865.7 | 1.819× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 950.0 | 521.1 | 1.823× |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,608.2 | 881.6 | 1.824× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 677.9 | 368.4 | 1.840× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 691.0 | 375.0 | 1.843× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 697.8 | 377.7 | 1.848× |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,587.3 | 848.0 | 1.872× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,585.0 | 838.3 | 1.891× |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 659.0 | 347.6 | 1.895× |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 669.8 | 344.9 | 1.942× |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 672.6 | 342.5 | 1.964× |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 663.1 | 335.8 | 1.975× |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 709.4 | 357.6 | 1.984× |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 661.3 | 332.4 | 1.989× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,164.8 | 5,551.1 | 1.651× |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,160.9 | 5,291.8 | 1.731× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,170.0 | 5,296.7 | 1.731× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,308.4 | 5,299.0 | 1.757× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.0 | 5,066.6 | 1.778× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,124.0 | 4,999.8 | 1.825× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,418.8 | 4,997.7 | 1.885× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,440.4 | 4,982.8 | 1.895× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,353.9 | 4,869.1 | 1.921× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,365.8 | 4,865.8 | 1.925× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.037× |
| Arguments: array copy | 8 × 3, float64 | 117.0 | 102.5 | 1.141× |
| zeros | 1,024 elements | 231.7 | 172.4 | 1.343× |
| zeros | 3 elements | 133.4 | 89.2 | 1.496× |
| Array method: copy | 3 elements | 173.8 | 101.3 | 1.714× |
| Array method: copy | 1,024 elements | 348.3 | 189.8 | 1.835× |
| array | 3 elements | 218.3 | 109.9 | 1.985× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 757.5 | 538.1 | 1.408× |
| Output reuse: trunc | 512 × 3, float64 | 412.5 | 206.6 | 1.997× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,065.4 | 2,633.8 | 1.923× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| integer less equal | 1,024 elements, int64 | 428.9 | 216.6 | 1.981× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: bincount weights | 8 elements | 349.1 | 180.8 | 1.932× |
