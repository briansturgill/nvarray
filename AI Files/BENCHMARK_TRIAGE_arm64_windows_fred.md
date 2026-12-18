# Benchmark triage below 2.0× NumPy

234 cases to review out of 369 below the cutoff. The performance triage ignore list covers 135.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 44 | 0.906× |
| Conversion and array protocol | 32 | 0.937× |
| Other elementwise and scalar operations | 30 | 1.182× |
| Reusable output | 30 | 0.807× |
| Broadcast elementwise | 27 | 1.647× |
| Reductions and linear algebra | 15 | 1.317× |
| Sorting, search and interpolation | 14 | 0.489× |
| Predicates and comparisons | 13 | 0.638× |
| Assembly and shape | 10 | 1.131× |
| Reversed-row elementwise | 10 | 1.717× |
| Creation and copy | 6 | 1.050× |
| Indexing and assignment | 3 | 1.059× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,306.1 | 9,169.3 | 0.906× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,452.1 | 8,648.0 | 0.977× |
| Column-major output: square | 128 × 256, float64, transposed | 5,834.0 | 5,725.6 | 1.019× |
| Column-major output: add | 128 × 256, int64, transposed | 8,778.7 | 8,525.1 | 1.030× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,562.4 | 4,955.6 | 1.122× |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,628.5 | 6,910.4 | 1.249× |
| Column-major output: equal | 128 × 256, float64, transposed | 8,625.2 | 6,330.1 | 1.363× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,495.2 | 6,181.0 | 1.374× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,445.0 | 6,031.8 | 1.400× |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,627.5 | 6,098.1 | 1.415× |
| Column-major output: invert | 128 × 256, int64, transposed | 5,922.6 | 4,145.9 | 1.429× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 298.6 | 206.6 | 1.445× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 331.2 | 228.0 | 1.453× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,604.6 | 5,870.2 | 1.466× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 332.2 | 224.0 | 1.483× |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,876.4 | 3,949.9 | 1.488× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,355.5 | 5,480.1 | 1.525× |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,661.0 | 5,622.5 | 1.540× |
| Column-major output: floor | 128 × 256, float64, transposed | 5,838.6 | 3,785.1 | 1.543× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 331.0 | 201.9 | 1.639× |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,642.5 | 5,264.4 | 1.642× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,646.9 | 3,428.2 | 1.647× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,908.5 | 6,479.6 | 1.684× |
| Column-major output: negative | 128 × 256, float64, transposed | 5,914.9 | 3,464.7 | 1.707× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 309.4 | 180.4 | 1.715× |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,389.3 | 4,864.9 | 1.724× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 330.2 | 191.2 | 1.727× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,585.2 | 3,197.6 | 1.747× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,712.2 | 6,067.8 | 1.765× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 326.6 | 179.2 | 1.822× |
| Column-major output: add | 128 × 256, float64, transposed | 8,673.8 | 4,739.6 | 1.830× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 303.2 | 164.4 | 1.845× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 301.1 | 162.2 | 1.857× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 302.9 | 161.7 | 1.873× |
| Column-major output: square | 16 × 8, float64, transposed | 350.4 | 187.0 | 1.874× |
| Column-major output: subtract | 16 × 8, float64, transposed | 375.4 | 199.8 | 1.879× |
| Column-major output: add | 16 × 8, float64, transposed | 377.1 | 199.0 | 1.895× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 303.2 | 159.9 | 1.896× |
| Column-major output: multiply | 16 × 8, float64, transposed | 377.8 | 198.9 | 1.899× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 331.8 | 172.8 | 1.920× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 332.6 | 172.8 | 1.925× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 332.4 | 172.6 | 1.926× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 344.2 | 174.8 | 1.970× |
| Column-major output: less | 128 × 256, float64, transposed | 8,629.5 | 4,336.1 | 1.990× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 3 elements | 76.7 | 81.8 | 0.937× |
| asarray | 1,024 elements | 76.9 | 81.5 | 0.944× |
| ascontiguousarray | 3 elements | 76.8 | 79.8 | 0.962× |
| ascontiguousarray | 1,024 elements | 76.7 | 79.5 | 0.964× |
| Array method: tobytes | 1,024 elements | 199.6 | 194.2 | 1.028× |
| Array method: tolist | 3 elements | 104.2 | 97.6 | 1.068× |
| Array method: tobytes | 3 elements | 84.4 | 77.6 | 1.088× |
| Arguments: asarray copy | 8 × 3, float64 | 93.0 | 83.5 | 1.114× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,150.9 | 44,593.3 | 1.125× |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 97.5 | 1.128× |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,284.4 | 48,714.0 | 1.135× |
| Array method: tolist | 1,024 elements | 11,628.2 | 10,035.1 | 1.159× |
| Array method: tolist.rows | 3 × 3 float64 | 161.1 | 136.4 | 1.181× |
| Array protocol: reversed | 3 int64 elements | 214.4 | 180.6 | 1.187× |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.8 | 99.7 | 1.202× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,317.8 | 38,961.8 | 1.317× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,165.6 | 35,392.6 | 1.333× |
| float64 | scalar 1,024 | 108.1 | 79.7 | 1.357× |
| float64 | scalar 3 | 108.7 | 79.5 | 1.367× |
| iterable | 3 elements | 108.8 | 75.6 | 1.440× |
| iterable | 1,024 elements | 108.8 | 75.3 | 1.445× |
| frombuffer.writable | 3 elements | 170.8 | 103.7 | 1.648× |
| frombuffer.writable | 1,024 elements | 173.1 | 103.6 | 1.671× |
| frombuffer | 1,024 elements | 173.8 | 98.8 | 1.759× |
| frombuffer | 3 elements | 173.8 | 98.7 | 1.762× |
| size | 1,024 elements | 184.8 | 104.0 | 1.776× |
| size | 3 elements | 183.6 | 103.3 | 1.776× |
| isscalar | 1,024 elements | 441.9 | 231.2 | 1.911× |
| Array protocol: unpickle | 1,024 int64 elements | 2,227.4 | 1,162.0 | 1.917× |
| isscalar | 3 elements | 442.9 | 229.5 | 1.930× |
| ndim | 1,024 elements | 155.8 | 78.0 | 1.997× |
| ndim | 3 elements | 156.6 | 78.4 | 1.997× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,386.3 | 1,173.3 | 1.182× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,574.4 | 1,143.7 | 1.377× |
| negative | 1,024 elements | 442.5 | 305.9 | 1.446× |
| squared length | 128 values, packed bool | 208.2 | 140.8 | 1.479× |
| integer add | 1,024 elements, int64 | 500.4 | 318.1 | 1.573× |
| sqrt | 1,024 elements | 638.1 | 390.3 | 1.635× |
| abs | 1,024 elements | 439.2 | 266.2 | 1.650× |
| integer operator.add | 1,024 elements, int64 | 502.2 | 303.8 | 1.653× |
| absolute | 1,024 elements | 439.6 | 265.1 | 1.659× |
| sqrt out | 512 elements | 467.5 | 275.0 | 1.700× |
| integer floor divide | 3 elements, int64 | 267.4 | 154.1 | 1.734× |
| integer maximum | 1,024 elements, int64 | 533.0 | 300.1 | 1.776× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 700.0 | 1.786× |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,575.0 | 880.0 | 1.790× |
| integer minimum | 1,024 elements, int64 | 546.2 | 300.2 | 1.819× |
| add | 1,024 elements | 508.7 | 277.4 | 1.834× |
| subtract | 1,024 elements | 511.1 | 274.6 | 1.862× |
| integer mod | 3 elements, int64 | 270.0 | 144.8 | 1.865× |
| integer remainder | 3 elements, int64 | 270.2 | 144.4 | 1.872× |
| multiply | 1,024 elements | 515.4 | 273.9 | 1.882× |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.889× |
| copysign | 1,024 elements | 758.5 | 394.1 | 1.924× |
| 2D vector component-wise division | pre-existing rows | 280.4 | 145.2 | 1.930× |
| divmod | 1,024 elements | 7,926.6 | 4,079.9 | 1.943× |
| square | 3 elements | 284.4 | 146.1 | 1.946× |
| Arguments: divmod partial out | 8 × 3, float64 | 965.9 | 493.0 | 1.959× |
| Arguments: round decimals | 8 × 3, float64 | 1,451.5 | 737.0 | 1.969× |
| integer operator.power | 3 elements, int64 | 282.1 | 141.9 | 1.989× |
| true divide | 1,024 elements | 509.0 | 255.3 | 1.993× |
| divide | 1,024 elements | 513.4 | 256.9 | 1.998× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,869.0 | 13,475.8 | 0.807× |
| Output reuse: add | 32,768 elements, packed float64 | 8,183.7 | 7,884.8 | 1.038× |
| Output reuse: clip | 512 × 3, float64 | 2,264.2 | 2,130.1 | 1.063× |
| Output reuse: add | 1,024 elements, packed float64 | 485.1 | 401.6 | 1.208× |
| Output reuse: isfinite | 512 × 3, float64 | 378.6 | 308.0 | 1.229× |
| Output reuse: isnan | 512 × 3, float64 | 391.8 | 307.2 | 1.275× |
| Output reuse: isinf | 512 × 3, float64 | 390.8 | 306.2 | 1.276× |
| Output reuse: minimum | 512 × 3, float64 | 887.1 | 662.6 | 1.339× |
| Output reuse: maximum | 512 × 3, float64 | 890.5 | 661.5 | 1.346× |
| Output reuse: sqrt | 512 × 3, float64 | 736.4 | 540.5 | 1.362× |
| Output reuse: square | 512 × 3, float64 | 403.9 | 241.5 | 1.672× |
| Output reuse: rint | 512 × 3, float64 | 403.0 | 238.4 | 1.690× |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,298.7 | 7,229.2 | 1.701× |
| Output reuse: amax | 512 × 3, float64 | 9,253.2 | 5,239.9 | 1.766× |
| Output reuse: divmod | 8 × 3, float64 | 875.9 | 491.7 | 1.781× |
| Output reuse: signbit | 512 × 3, float64 | 355.5 | 197.6 | 1.800× |
| Output reuse: floor | 512 × 3, float64 | 405.1 | 222.8 | 1.819× |
| Output reuse: square | 8 × 3, float64 | 212.4 | 115.2 | 1.843× |
| Output reuse: amin | 512 × 3, float64 | 9,256.0 | 4,942.9 | 1.873× |
| Output reuse: negative | 512 × 3, float64 | 405.8 | 216.7 | 1.873× |
| Output reuse: ceil | 512 × 3, float64 | 405.4 | 214.5 | 1.890× |
| Output reuse: trunc | 512 × 3, float64 | 409.1 | 214.8 | 1.905× |
| Output reuse: divide | 512 × 3, float64 | 671.9 | 352.5 | 1.906× |
| Output reuse: abs | 512 × 3, float64 | 412.2 | 215.8 | 1.911× |
| Output reuse: less | 512 × 3, float64 | 751.8 | 382.4 | 1.966× |
| Output reuse: less equal | 512 × 3, float64 | 753.0 | 383.0 | 1.966× |
| Output reuse: equal | 512 × 3, float64 | 752.0 | 381.9 | 1.969× |
| Output reuse: greater equal | 512 × 3, float64 | 755.1 | 382.2 | 1.976× |
| Output reuse: greater | 512 × 3, float64 | 756.9 | 381.2 | 1.985× |
| Output reuse: not equal | 512 × 3, float64 | 757.2 | 381.1 | 1.987× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,959.5 | 1,189.8 | 1.647× |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.8 | 1,187.1 | 1.649× |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,960.2 | 1,187.1 | 1.651× |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,964.0 | 1,187.1 | 1.654× |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,978.3 | 1,185.0 | 1.670× |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,001.3 | 1,182.8 | 1.692× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 793.0 | 446.1 | 1.778× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,101.8 | 1,164.5 | 1.805× |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,105.3 | 1,164.8 | 1.807× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,103.1 | 1,156.6 | 1.818× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,106.9 | 1,157.2 | 1.821× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 794.4 | 435.2 | 1.825× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 796.7 | 435.0 | 1.831× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 795.9 | 432.8 | 1.839× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 793.4 | 421.1 | 1.884× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.4 | 419.5 | 1.889× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.7 | 1,169.7 | 1.928× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 840.6 | 433.4 | 1.940× |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 845.9 | 432.6 | 1.955× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 430.4 | 1.962× |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 845.9 | 430.3 | 1.966× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,244.8 | 1,139.4 | 1.970× |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.4 | 1,136.9 | 1.972× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.4 | 1,137.7 | 1.972× |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.3 | 1,137.1 | 1.973× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.8 | 1,138.5 | 1.977× |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,001.5 | 1,010.9 | 1.980× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| vector norm: ord=-2, axis=0 | 512 elements | 5,966.4 | 4,530.4 | 1.317× |
| vector norm: ord=3, axis=0 | 512 elements | 5,992.0 | 4,529.4 | 1.323× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,124.3 | 19,645.1 | 1.330× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,302.0 | 147,247.9 | 1.387× |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,356.7 | 1,373.5 | 1.716× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,049.9 | 9,512.0 | 1.792× |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,425.0 | 1.825× |
| vector norm: ord=1, axis=0 | 512 elements | 1,348.8 | 734.2 | 1.837× |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,400.0 | 1.857× |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,335.0 | 7,662.4 | 1.871× |
| Array method: prod | 1,024 elements | 1,737.2 | 923.0 | 1.882× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,675.0 | 1,400.0 | 1.911× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.923× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,275.0 | 1.961× |
| vector norm: ord=2, axis=0 | 512 elements | 1,572.2 | 795.1 | 1.977× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,242.8 | 10,718.0 | 0.489× |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,511.6 | 10,515.4 | 0.524× |
| sort | 16 × 64, finite float64, strided axis 0 | 8,178.4 | 13,478.6 | 0.607× |
| Order queries: argmax | 8 × 16 float64, axis 1 | 717.0 | 652.0 | 1.100× |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,102.8 | 4,088.5 | 1.248× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,034.6 | 3,753.5 | 1.341× |
| interp.periodic | 1,024 elements | 25,957.2 | 16,614.7 | 1.562× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,967.0 | 10,077.6 | 1.584× |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,223.8 | 3,279.8 | 1.593× |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,690.6 | 5,917.9 | 1.637× |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,682.3 | 2,131.8 | 1.727× |
| Arguments: searchsorted right | 512 elements | 687.5 | 380.0 | 1.809× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 308,644.2 | 164,222.6 | 1.879× |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 864.0 | 452.4 | 1.910× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| isclose | 128 × 128, strided int64, broadcast column | 52,619.6 | 82,434.4 | 0.638× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,879.2 | 3,688.1 | 1.052× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,265.2 | 4,551.1 | 1.157× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,869.1 | 3,288.0 | 1.177× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,330.0 | 19,434.2 | 1.303× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,694.9 | 2,062.5 | 1.307× |
| allclose | 128 × 128, strided float64, broadcast column | 52,850.8 | 39,811.5 | 1.328× |
| isclose | 128 × 128, strided float64, broadcast column | 52,916.1 | 39,553.3 | 1.338× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,849.9 | 2,856.4 | 1.348× |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 281.9 | 144.5 | 1.951× |
| isnan | 1,024 elements | 465.6 | 235.5 | 1.977× |
| isinf | 1,024 elements | 466.9 | 236.2 | 1.977× |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 277.4 | 140.2 | 1.979× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 184.2 | 162.8 | 1.131× |
| Array method: transpose | 1,024 elements | 175.6 | 150.2 | 1.169× |
| Array method: reshape | 1,024 elements | 152.8 | 129.4 | 1.181× |
| Array method: ravel | 3 elements | 104.2 | 79.4 | 1.312× |
| Array method: ravel | 1,024 elements | 104.2 | 79.2 | 1.314× |
| Array method: reshape | 3 elements | 152.4 | 115.6 | 1.319× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,780.8 | 1,116.2 | 1.595× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 978.9 | 503.4 | 1.945× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 989.1 | 501.6 | 1.972× |
| Array method: flatten | 3 elements | 178.1 | 89.2 | 1.997× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 680.3 | 396.1 | 1.717× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.3 | 541.8 | 1.776× |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 364.5 | 1.876× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 725.0 | 386.4 | 1.877× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,935.8 | 1,031.2 | 1.877× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 966.2 | 507.8 | 1.903× |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 689.5 | 361.7 | 1.906× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,924.6 | 1,004.7 | 1.916× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 757.0 | 392.2 | 1.930× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,988.1 | 1,018.6 | 1.952× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.050× |
| Arguments: array copy | 8 × 3, float64 | 96.8 | 84.0 | 1.153× |
| zeros | 1,024 elements | 244.4 | 166.3 | 1.469× |
| zeros | 3 elements | 134.9 | 81.2 | 1.660× |
| ones | 1,024 elements | 768.6 | 416.0 | 1.848× |
| Array method: copy | 3 elements | 173.3 | 87.0 | 1.994× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,512.3 | 13,710.0 | 1.059× |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,817.0 | 2,179.8 | 1.751× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,086.8 | 1,724.0 | 1.790× |
