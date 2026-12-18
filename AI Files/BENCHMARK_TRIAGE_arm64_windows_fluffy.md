# Benchmark triage below 2.0× NumPy

252 cases to review out of 383 below the cutoff. The performance triage ignore list covers 131.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 50 | 1.190× |
| Other elementwise and scalar operations | 38 | 1.195× |
| Conversion and array protocol | 31 | 0.935× |
| Reusable output | 29 | 0.828× |
| Broadcast elementwise | 26 | 1.644× |
| Reductions and linear algebra | 18 | 1.351× |
| Predicates and comparisons | 17 | 0.659× |
| Sorting, search and interpolation | 13 | 0.490× |
| Assembly and shape | 9 | 1.108× |
| Reversed-row elementwise | 9 | 1.764× |
| Creation and copy | 8 | 1.050× |
| Indexing and assignment | 4 | 1.026× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,814.0 | 7,405.2 | 1.190× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,687.9 | 4,622.9 | 1.230× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,851.2 | 4,594.6 | 1.273× |
| Column-major output: square | 128 × 256, float64, transposed | 6,090.0 | 4,490.4 | 1.356× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,679.2 | 4,130.4 | 1.375× |
| Column-major output: invert | 128 × 256, int64, transposed | 6,089.2 | 4,363.8 | 1.395× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,843.9 | 4,157.2 | 1.406× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 320.9 | 227.8 | 1.409× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 294.2 | 207.1 | 1.421× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,838.5 | 6,114.1 | 1.446× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 341.1 | 233.7 | 1.460× |
| Column-major output: divide | 128 × 256, float64, transposed | 9,088.5 | 6,220.2 | 1.461× |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,678.0 | 5,561.1 | 1.560× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,955.4 | 5,666.2 | 1.580× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 340.9 | 214.6 | 1.588× |
| Column-major output: add | 128 × 256, float64, transposed | 9,046.2 | 5,648.8 | 1.601× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 334.5 | 201.5 | 1.660× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 305.1 | 180.0 | 1.695× |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,625.4 | 5,062.6 | 1.704× |
| Column-major output: floor | 128 × 256, float64, transposed | 6,119.0 | 3,584.3 | 1.707× |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,493.4 | 4,922.7 | 1.725× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,674.4 | 3,210.3 | 1.768× |
| Column-major output: multiply | 16 × 8, float64, transposed | 359.6 | 202.1 | 1.780× |
| Column-major output: subtract | 16 × 8, float64, transposed | 372.8 | 209.1 | 1.783× |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,071.5 | 5,086.9 | 1.783× |
| Column-major output: less | 128 × 256, float64, transposed | 9,091.2 | 5,093.4 | 1.785× |
| Column-major output: square | 16 × 8, float64, transposed | 346.2 | 193.8 | 1.786× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 297.5 | 166.5 | 1.787× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 329.9 | 184.4 | 1.788× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,557.1 | 4,740.9 | 1.805× |
| Column-major output: add | 16 × 8, float64, transposed | 366.9 | 202.1 | 1.815× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 299.8 | 164.5 | 1.822× |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,018.4 | 3,302.2 | 1.823× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 303.5 | 166.5 | 1.823× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 295.9 | 161.2 | 1.835× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 334.1 | 180.2 | 1.854× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 319.6 | 171.3 | 1.866× |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,793.7 | 4,709.3 | 1.867× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,827.1 | 5,787.2 | 1.871× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 331.2 | 176.6 | 1.876× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,739.6 | 4,645.9 | 1.881× |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,656.6 | 4,581.4 | 1.890× |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,603.2 | 4,506.1 | 1.909× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 353.0 | 184.7 | 1.911× |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 378.4 | 197.2 | 1.918× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,103.0 | 3,142.5 | 1.942× |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,053.4 | 4,599.1 | 1.969× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,214.0 | 5,650.1 | 1.985× |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 377.0 | 188.8 | 1.997× |
| Column-major output: add | 16 × 8, int64, transposed | 376.1 | 188.1 | 2.000× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,465.8 | 1,226.2 | 1.195× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,601.7 | 1,212.2 | 1.321× |
| negative | 1,024 elements | 414.4 | 312.9 | 1.324× |
| squared length | 128 values, packed bool | 197.7 | 139.8 | 1.414× |
| integer add | 1,024 elements, int64 | 476.6 | 333.0 | 1.431× |
| abs | 1,024 elements | 423.5 | 270.6 | 1.565× |
| integer operator.add | 1,024 elements, int64 | 480.6 | 304.6 | 1.577× |
| sqrt | 1,024 elements | 625.1 | 395.6 | 1.580× |
| absolute | 1,024 elements | 426.5 | 265.6 | 1.605× |
| integer floor divide | 3 elements, int64 | 248.6 | 150.6 | 1.651× |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 895.0 | 1.693× |
| integer minimum | 1,024 elements, int64 | 511.9 | 298.7 | 1.714× |
| sqrt out | 512 elements | 480.0 | 280.0 | 1.714× |
| integer maximum | 1,024 elements, int64 | 523.6 | 299.9 | 1.746× |
| in-place power | 3 elements | 350.0 | 200.0 | 1.750× |
| integer mod | 3 elements, int64 | 257.1 | 145.1 | 1.772× |
| integer remainder | 3 elements, int64 | 257.9 | 145.0 | 1.778× |
| subtract | 1,024 elements | 491.9 | 275.6 | 1.785× |
| Arguments: round decimals | 8 × 3, float64 | 1,370.5 | 750.2 | 1.827× |
| multiply | 1,024 elements | 495.1 | 270.4 | 1.831× |
| square | 3 elements | 274.5 | 149.0 | 1.842× |
| add | 1,024 elements | 499.5 | 270.7 | 1.845× |
| copysign | 1,024 elements | 730.1 | 393.4 | 1.856× |
| 2D vector component-wise division | pre-existing rows | 261.6 | 140.8 | 1.858× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 950.0 | 500.0 | 1.900× |
| minimum | 1,024 elements | 490.6 | 257.9 | 1.902× |
| true divide | 1,024 elements | 493.5 | 258.3 | 1.911× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 675.0 | 1.926× |
| divide | 1,024 elements | 505.4 | 260.6 | 1.939× |
| nanmin | 1,024 elements, finite/NaN | 1,814.8 | 929.1 | 1.953× |
| Arguments: divmod partial out | 8 × 3, float64 | 960.1 | 490.6 | 1.957× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,225.0 | 625.0 | 1.960× |
| integer operator.power | 3 elements, int64 | 266.0 | 135.2 | 1.968× |
| right shift | 1,024 elements | 527.2 | 267.8 | 1.969× |
| nanmax | 1,024 elements, finite/NaN | 1,858.5 | 941.2 | 1.975× |
| divmod | 1,024 elements | 8,104.4 | 4,089.8 | 1.982× |
| logical and | 3 elements | 261.2 | 131.7 | 1.984× |
| square | 1,024 elements | 463.2 | 233.0 | 1.988× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 80.7 | 86.2 | 0.935× |
| asarray | 3 elements | 80.7 | 86.2 | 0.936× |
| ascontiguousarray | 1,024 elements | 80.8 | 84.8 | 0.953× |
| ascontiguousarray | 3 elements | 81.3 | 84.8 | 0.959× |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 102.5 | 0.976× |
| Array method: tobytes | 1,024 elements | 200.1 | 203.2 | 0.985× |
| Array method: tobytes | 3 elements | 79.7 | 77.4 | 1.030× |
| Array method: tolist | 3 elements | 106.4 | 97.6 | 1.091× |
| Arguments: asarray copy | 8 × 3, float64 | 95.0 | 85.2 | 1.114× |
| Array method: tolist | 1,024 elements | 11,861.2 | 10,508.0 | 1.129× |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,561.5 | 50,869.8 | 1.132× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,207.5 | 44,975.2 | 1.139× |
| Array protocol: reversed | 3 int64 elements | 214.8 | 186.4 | 1.152× |
| Array method: tolist.rows | 3 × 3 float64 | 154.7 | 131.4 | 1.177× |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.0 | 90.4 | 1.217× |
| float64 | scalar 3 | 108.5 | 84.2 | 1.288× |
| float64 | scalar 1,024 | 109.0 | 84.4 | 1.291× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 53,363.1 | 40,089.3 | 1.331× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 48,350.3 | 35,036.7 | 1.380× |
| iterable | 1,024 elements | 118.2 | 78.2 | 1.510× |
| iterable | 3 elements | 119.2 | 77.8 | 1.534× |
| frombuffer.writable | 1,024 elements | 166.7 | 96.9 | 1.720× |
| frombuffer.writable | 3 elements | 168.2 | 96.7 | 1.740× |
| frombuffer | 1,024 elements | 163.7 | 93.8 | 1.746× |
| size | 1,024 elements | 184.1 | 104.2 | 1.766× |
| frombuffer | 3 elements | 167.2 | 93.4 | 1.790× |
| size | 3 elements | 187.8 | 103.4 | 1.816× |
| Array protocol: unpickle | 1,024 int64 elements | 2,301.2 | 1,243.5 | 1.851× |
| Arguments: empty like shape | 8 × 3, float64 | 271.5 | 143.9 | 1.887× |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 162.5 | 1.908× |
| isscalar | 1,024 elements | 446.9 | 225.8 | 1.979× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,111.5 | 13,421.4 | 0.828× |
| Output reuse: clip | 512 × 3, float64 | 2,274.8 | 2,177.7 | 1.045× |
| Output reuse: add | 1,024 elements, packed float64 | 451.1 | 403.6 | 1.118× |
| Output reuse: isfinite | 512 × 3, float64 | 379.0 | 313.0 | 1.211× |
| Output reuse: isinf | 512 × 3, float64 | 382.9 | 306.9 | 1.248× |
| Output reuse: isnan | 512 × 3, float64 | 381.4 | 304.9 | 1.251× |
| Output reuse: maximum | 512 × 3, float64 | 857.8 | 660.0 | 1.300× |
| Output reuse: minimum | 512 × 3, float64 | 858.6 | 659.6 | 1.302× |
| Output reuse: sqrt | 512 × 3, float64 | 727.4 | 548.1 | 1.327× |
| Output reuse: rint | 512 × 3, float64 | 390.8 | 236.2 | 1.655× |
| Output reuse: square | 512 × 3, float64 | 396.2 | 230.9 | 1.716× |
| Output reuse: signbit | 512 × 3, float64 | 344.0 | 195.5 | 1.760× |
| Output reuse: divmod | 8 × 3, float64 | 834.1 | 473.0 | 1.764× |
| Output reuse: amax | 512 × 3, float64 | 9,254.0 | 5,231.6 | 1.769× |
| Output reuse: divide | 512 × 3, float64 | 628.9 | 349.8 | 1.798× |
| Output reuse: floor | 512 × 3, float64 | 409.8 | 225.1 | 1.821× |
| Output reuse: ceil | 512 × 3, float64 | 395.1 | 214.0 | 1.846× |
| Output reuse: less equal | 512 × 3, float64 | 726.5 | 393.4 | 1.847× |
| Output reuse: add | 32,768 elements, packed float64 | 8,522.2 | 4,546.8 | 1.874× |
| Output reuse: amin | 512 × 3, float64 | 9,285.4 | 4,950.0 | 1.876× |
| Output reuse: less | 512 × 3, float64 | 718.9 | 382.1 | 1.881× |
| Output reuse: greater equal | 512 × 3, float64 | 722.9 | 381.1 | 1.897× |
| Output reuse: square | 8 × 3, float64 | 203.1 | 107.0 | 1.898× |
| Output reuse: greater | 512 × 3, float64 | 725.9 | 381.6 | 1.902× |
| Output reuse: not equal | 512 × 3, float64 | 725.0 | 380.4 | 1.906× |
| Output reuse: equal | 512 × 3, float64 | 725.6 | 380.8 | 1.906× |
| Output reuse: trunc | 512 × 3, float64 | 396.6 | 206.8 | 1.918× |
| Output reuse: negative | 512 × 3, float64 | 398.4 | 206.6 | 1.929× |
| Output reuse: abs | 512 × 3, float64 | 409.2 | 210.0 | 1.949× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.4 | 1,211.3 | 1.644× |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,944.0 | 1,180.7 | 1.647× |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,004.1 | 1,216.8 | 1.647× |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,008.8 | 1,210.9 | 1.659× |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,963.8 | 1,181.1 | 1.663× |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,031.4 | 1,195.5 | 1.699× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,159.6 | 1,269.3 | 1.701× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,087.1 | 1,182.0 | 1.766× |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,083.0 | 1,179.7 | 1.766× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,173.4 | 1,186.9 | 1.831× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 782.8 | 427.4 | 1.832× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 780.6 | 425.8 | 1.833× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 778.7 | 423.2 | 1.840× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,135.3 | 1,156.8 | 1.846× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 816.2 | 438.4 | 1.862× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.3 | 403.1 | 1.911× |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 836.1 | 431.1 | 1.940× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 797.2 | 409.4 | 1.948× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,280.7 | 1,163.3 | 1.961× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 832.8 | 423.1 | 1.969× |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,286.2 | 1,161.2 | 1.969× |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,233.0 | 1,131.2 | 1.974× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.8 | 1,135.6 | 1.974× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.2 | 1,133.6 | 1.977× |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 849.0 | 426.5 | 1.990× |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,038.1 | 1,020.7 | 1.997× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,287.9 | 20,201.8 | 1.351× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,145.4 | 152,183.4 | 1.387× |
| vector norm: ord=-2, axis=0 | 512 elements | 5,814.6 | 3,871.4 | 1.502× |
| vector norm: ord=3, axis=0 | 512 elements | 5,839.9 | 3,852.2 | 1.516× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,713.4 | 11,656.8 | 1.520× |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,363.8 | 1,369.9 | 1.726× |
| vector norm: ord=1, axis=0 | 512 elements | 1,281.2 | 734.1 | 1.745× |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.800× |
| vector norm: ord=2, axis=0 | 512 elements | 1,496.2 | 814.6 | 1.837× |
| Array method: prod | 1,024 elements | 1,699.6 | 921.8 | 1.844× |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,934.8 | 8,062.2 | 1.852× |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 1,475.0 | 1.864× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.923× |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 5,225.0 | 1.923× |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,524.9 | 1.955× |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,349.9 | 1,200.0 | 1.958× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,350.0 | 1.963× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,400.0 | 1.964× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| isclose | 128 × 128, strided int64, broadcast column | 56,325.9 | 85,410.8 | 0.659× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 4,129.4 | 3,353.9 | 1.231× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,785.4 | 2,162.7 | 1.288× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,313.3 | 20,182.2 | 1.304× |
| isclose | 128 × 128, strided float64, broadcast column | 55,128.2 | 41,884.9 | 1.316× |
| allclose | 128 × 128, strided float64, broadcast column | 55,011.2 | 40,947.1 | 1.343× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,265.2 | 3,392.4 | 1.552× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 4,276.6 | 2,749.9 | 1.555× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 4,186.4 | 2,509.9 | 1.668× |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,379.6 | 2,945.1 | 1.827× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,280.1 | 2,872.3 | 1.838× |
| isnan | 1,024 elements | 440.8 | 238.7 | 1.847× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,264.5 | 2,836.4 | 1.856× |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 263.0 | 141.2 | 1.862× |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 274.8 | 145.3 | 1.891× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,165.9 | 2,186.4 | 1.905× |
| isinf | 1,024 elements | 447.6 | 232.1 | 1.928× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,536.1 | 11,287.3 | 0.490× |
| sort | 16 × 64, finite float64, strided axis 0 | 5,208.0 | 9,490.9 | 0.549× |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,731.9 | 9,783.1 | 0.586× |
| Order queries: argmax | 8 × 16 float64, axis 1 | 718.2 | 671.9 | 1.069× |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,273.8 | 4,164.6 | 1.266× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,110.1 | 3,772.1 | 1.355× |
| interp.periodic | 1,024 elements | 25,476.6 | 17,719.3 | 1.438× |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,017.2 | 3,292.0 | 1.524× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,940.5 | 10,695.4 | 1.584× |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,734.8 | 2,074.4 | 1.800× |
| Arguments: searchsorted right | 512 elements | 685.0 | 370.0 | 1.851× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 313,038.0 | 164,594.4 | 1.902× |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 898.8 | 469.6 | 1.914× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 140.2 | 126.6 | 1.108× |
| Array method: transpose | 3 elements | 171.4 | 145.9 | 1.175× |
| Array method: transpose | 1,024 elements | 173.9 | 145.3 | 1.196× |
| Array method: reshape | 3 elements | 141.2 | 113.9 | 1.240× |
| Array method: ravel | 1,024 elements | 96.5 | 76.8 | 1.258× |
| Array method: ravel | 3 elements | 98.9 | 75.0 | 1.320× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,723.9 | 1,043.7 | 1.652× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,050.6 | 567.2 | 1.852× |
| Array method: flatten | 3 elements | 165.0 | 83.8 | 1.968× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 958.2 | 543.2 | 1.764× |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 678.7 | 380.5 | 1.784× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,964.8 | 1,089.7 | 1.803× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 677.5 | 373.6 | 1.813× |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 658.2 | 354.9 | 1.855× |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 676.1 | 360.9 | 1.874× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 727.0 | 384.8 | 1.889× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 955.6 | 494.9 | 1.931× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,930.3 | 976.2 | 1.977× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.050× |
| Arguments: array copy | 8 × 3, float64 | 93.8 | 86.5 | 1.085× |
| zeros | 1,024 elements | 238.7 | 170.9 | 1.396× |
| zeros | 3 elements | 123.4 | 80.7 | 1.530× |
| ones | 1,024 elements | 730.3 | 439.9 | 1.660× |
| full | 1,024 elements | 701.9 | 368.6 | 1.904× |
| empty like | 3 elements | 217.2 | 111.8 | 1.943× |
| Array method: copy | 3 elements | 165.1 | 83.9 | 1.967× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,897.4 | 14,513.0 | 1.026× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,200.7 | 1,780.8 | 1.797× |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 4,022.8 | 2,234.6 | 1.800× |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 345.7 | 174.4 | 1.982× |
