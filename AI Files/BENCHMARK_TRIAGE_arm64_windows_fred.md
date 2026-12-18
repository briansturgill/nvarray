# Benchmark triage below 2.0× NumPy

193 cases to review out of 324 below the cutoff. The performance triage ignore list covers 131.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 31 | 1.030× |
| Conversion and array protocol | 31 | 0.941× |
| Reusable output | 26 | 1.061× |
| Broadcast elementwise | 25 | 1.624× |
| Other elementwise and scalar operations | 25 | 1.210× |
| Reductions and linear algebra | 15 | 1.299× |
| Reversed-row elementwise | 9 | 1.748× |
| Assembly and shape | 8 | 1.170× |
| Predicates and comparisons | 8 | 1.267× |
| Sorting, search and interpolation | 7 | 1.090× |
| Creation and copy | 5 | 0.955× |
| Indexing and assignment | 3 | 1.111× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,966.0 | 10,644.3 | 1.030× |
| Column-major output: add | 128 × 256, float64, transposed | 8,598.3 | 7,259.4 | 1.184× |
| Column-major output: square | 128 × 256, float64, transposed | 5,851.2 | 4,738.8 | 1.235× |
| Column-major output: add | 128 × 256, int64, transposed | 8,627.7 | 6,303.2 | 1.369× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 323.2 | 226.0 | 1.430× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 293.2 | 204.0 | 1.437× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,497.4 | 3,778.8 | 1.455× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 323.5 | 220.7 | 1.466× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 322.0 | 199.8 | 1.612× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 327.8 | 193.3 | 1.696× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 308.0 | 179.2 | 1.719× |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,543.2 | 4,945.9 | 1.727× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,271.8 | 4,665.3 | 1.773× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,385.3 | 4,604.7 | 1.821× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 294.5 | 160.5 | 1.835× |
| Column-major output: square | 16 × 8, float64, transposed | 344.5 | 186.5 | 1.847× |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.5 | 200.0 | 1.853× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 327.7 | 176.8 | 1.854× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 297.0 | 159.3 | 1.864× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 298.2 | 159.8 | 1.866× |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,334.0 | 4,457.8 | 1.870× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 296.3 | 158.0 | 1.875× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,565.3 | 4,567.1 | 1.875× |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.0 | 199.2 | 1.888× |
| Column-major output: add | 16 × 8, float64, transposed | 380.2 | 199.5 | 1.906× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 324.5 | 170.0 | 1.909× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 329.5 | 172.5 | 1.910× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 326.0 | 170.5 | 1.912× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,252.4 | 4,304.2 | 1.917× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 336.2 | 174.0 | 1.932× |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 371.2 | 189.5 | 1.959× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 3 elements | 77.0 | 81.8 | 0.941× |
| asarray | 1,024 elements | 77.0 | 81.3 | 0.947× |
| ascontiguousarray | 1,024 elements | 76.5 | 79.7 | 0.960× |
| ascontiguousarray | 3 elements | 79.0 | 79.5 | 0.994× |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | 1.000× |
| Arguments: asarray copy | 8 × 3, float64 | 92.0 | 90.5 | 1.017× |
| Array method: tobytes | 1,024 elements | 198.8 | 194.3 | 1.023× |
| Array method: tolist | 3 elements | 104.5 | 97.6 | 1.071× |
| Array method: tobytes | 3 elements | 84.1 | 77.4 | 1.087× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,045.7 | 44,989.2 | 1.112× |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,094.0 | 48,832.7 | 1.128× |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.5 | 103.0 | 1.160× |
| Array method: tolist | 1,024 elements | 11,675.0 | 10,054.5 | 1.161× |
| Array method: tolist.rows | 3 × 3 float64 | 162.0 | 137.7 | 1.176× |
| Array protocol: reversed | 3 int64 elements | 214.6 | 181.1 | 1.185× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,970.7 | 35,862.3 | 1.310× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,194.8 | 38,898.8 | 1.316× |
| float64 | scalar 3 | 109.5 | 78.8 | 1.390× |
| float64 | scalar 1,024 | 109.8 | 78.7 | 1.395× |
| iterable | 1,024 elements | 111.7 | 75.0 | 1.489× |
| iterable | 3 elements | 112.2 | 75.2 | 1.492× |
| frombuffer.writable | 1,024 elements | 170.2 | 104.0 | 1.637× |
| frombuffer.writable | 3 elements | 170.8 | 104.0 | 1.642× |
| frombuffer | 1,024 elements | 171.3 | 99.0 | 1.730× |
| frombuffer | 3 elements | 174.5 | 99.2 | 1.759× |
| size | 3 elements | 184.2 | 100.8 | 1.827× |
| size | 1,024 elements | 185.2 | 100.5 | 1.843× |
| isscalar | 1,024 elements | 441.0 | 234.3 | 1.882× |
| Array protocol: unpickle | 1,024 int64 elements | 2,225.1 | 1,177.6 | 1.890× |
| isscalar | 3 elements | 445.0 | 231.0 | 1.926× |
| Arguments: empty like shape | 8 × 3, float64 | 279.5 | 142.5 | 1.961× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: clip | 512 × 3, float64 | 2,257.5 | 2,127.0 | 1.061× |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,971.5 | 10,306.2 | 1.065× |
| Output reuse: add | 1,024 elements, packed float64 | 462.8 | 401.5 | 1.153× |
| Output reuse: maximum | 512 × 3, float64 | 875.8 | 661.5 | 1.324× |
| Output reuse: minimum | 512 × 3, float64 | 876.5 | 661.0 | 1.326× |
| Output reuse: sqrt | 512 × 3, float64 | 739.8 | 539.0 | 1.373× |
| Output reuse: rint | 512 × 3, float64 | 402.5 | 236.3 | 1.703× |
| Output reuse: square | 512 × 3, float64 | 413.8 | 234.2 | 1.767× |
| Output reuse: amax | 512 × 3, float64 | 9,269.7 | 5,239.5 | 1.769× |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 491.5 | 1.831× |
| Output reuse: floor | 512 × 3, float64 | 407.2 | 218.0 | 1.868× |
| Output reuse: amin | 512 × 3, float64 | 9,259.0 | 4,938.0 | 1.875× |
| Output reuse: divide | 512 × 3, float64 | 660.3 | 350.5 | 1.884× |
| Output reuse: ceil | 512 × 3, float64 | 408.5 | 214.0 | 1.909× |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,494.7 | 6,533.8 | 1.912× |
| Output reuse: abs | 512 × 3, float64 | 413.0 | 214.2 | 1.928× |
| Output reuse: isfinite | 512 × 3, float64 | 376.7 | 194.5 | 1.937× |
| Output reuse: greater | 512 × 3, float64 | 741.0 | 382.0 | 1.940× |
| Output reuse: less | 512 × 3, float64 | 742.5 | 380.5 | 1.951× |
| Output reuse: not equal | 512 × 3, float64 | 744.3 | 381.0 | 1.954× |
| Output reuse: greater equal | 512 × 3, float64 | 742.5 | 379.2 | 1.958× |
| Output reuse: less equal | 512 × 3, float64 | 746.0 | 380.5 | 1.961× |
| Output reuse: trunc | 512 × 3, float64 | 410.0 | 207.0 | 1.981× |
| Output reuse: equal | 512 × 3, float64 | 752.7 | 379.7 | 1.982× |
| Output reuse: square | 8 × 3, float64 | 213.0 | 107.3 | 1.985× |
| Output reuse: degrees | 8 × 3, float64 | 226.5 | 114.0 | 1.987× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.3 | 1,207.8 | 1.624× |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,967.2 | 1,193.7 | 1.648× |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.1 | 1,192.2 | 1.653× |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.5 | 1,187.1 | 1.661× |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,967.2 | 1,182.0 | 1.664× |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,998.8 | 1,187.1 | 1.684× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,128.9 | 1,168.0 | 1.823× |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,114.8 | 1,157.0 | 1.828× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,127.0 | 1,163.3 | 1.828× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,128.1 | 1,153.1 | 1.846× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 814.1 | 439.1 | 1.854× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.8 | 427.3 | 1.874× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 803.1 | 428.5 | 1.874× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 803.9 | 427.3 | 1.881× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,224.6 | 1,159.8 | 1.918× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.8 | 417.2 | 1.919× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.8 | 1,140.2 | 1.980× |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.9 | 1,137.9 | 1.987× |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 843.4 | 424.2 | 1.988× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,269.1 | 1,139.1 | 1.992× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,268.0 | 1,138.3 | 1.992× |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.3 | 1,138.3 | 1.994× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 848.0 | 424.6 | 1.997× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.2 | 400.0 | 1.998× |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 849.2 | 425.0 | 1.998× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,343.5 | 1,110.4 | 1.210× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,543.1 | 1,126.6 | 1.370× |
| negative | 1,024 elements | 463.9 | 307.0 | 1.511× |
| integer add | 1,024 elements, int64 | 510.7 | 317.6 | 1.608× |
| integer operator.add | 1,024 elements, int64 | 505.2 | 302.9 | 1.668× |
| sqrt | 1,024 elements | 665.8 | 394.1 | 1.689× |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 880.0 | 1.773× |
| absolute | 1,024 elements | 466.9 | 263.0 | 1.775× |
| sqrt out | 512 elements | 480.0 | 270.0 | 1.778× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 699.9 | 1.786× |
| abs | 1,024 elements | 478.2 | 262.9 | 1.819× |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.889× |
| integer maximum | 1,024 elements, int64 | 566.4 | 299.0 | 1.894× |
| integer minimum | 1,024 elements, int64 | 567.0 | 298.8 | 1.898× |
| copysign | 1,024 elements | 752.5 | 396.2 | 1.899× |
| Arguments: round decimals | 8 × 3, float64 | 1,405.0 | 737.3 | 1.906× |
| 2D vector component-wise division | pre-existing rows | 280.0 | 146.0 | 1.918× |
| Arguments: divmod partial out | 8 × 3, float64 | 958.0 | 499.5 | 1.918× |
| square | 3 elements | 278.7 | 145.2 | 1.919× |
| integer floor divide | 3 elements, int64 | 291.7 | 151.9 | 1.920× |
| squared length | 128 values, packed bool | 208.7 | 107.7 | 1.938× |
| add | 1,024 elements | 539.8 | 275.7 | 1.958× |
| divmod | 1,024 elements | 7,907.1 | 4,030.9 | 1.962× |
| multiply | 1,024 elements | 538.4 | 273.2 | 1.971× |
| subtract | 1,024 elements | 547.9 | 274.4 | 1.997× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,065.7 | 13,134.6 | 1.299× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,069.7 | 19,896.5 | 1.310× |
| vector norm: ord=-2, axis=0 | 512 elements | 6,014.0 | 4,529.8 | 1.328× |
| vector norm: ord=3, axis=0 | 512 elements | 6,045.8 | 4,543.7 | 1.331× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,003.2 | 147,715.5 | 1.388× |
| vector norm: ord=1, axis=0 | 512 elements | 1,364.5 | 735.0 | 1.856× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.857× |
| Array method: prod | 1,024 elements | 1,730.0 | 924.0 | 1.872× |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,320.5 | 7,646.5 | 1.873× |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.917× |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.917× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.923× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.923× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.923× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.929× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 685.5 | 392.2 | 1.748× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 970.3 | 541.0 | 1.794× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 717.2 | 384.4 | 1.866× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,952.0 | 1,026.2 | 1.902× |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.7 | 364.1 | 1.905× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 968.0 | 505.5 | 1.915× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 749.2 | 389.1 | 1.925× |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 689.8 | 357.8 | 1.928× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,923.4 | 989.8 | 1.943× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 151.5 | 129.5 | 1.170× |
| Array method: transpose | 1,024 elements | 173.5 | 148.2 | 1.171× |
| Array method: transpose | 3 elements | 187.2 | 152.7 | 1.226× |
| Array method: ravel | 1,024 elements | 100.1 | 79.1 | 1.265× |
| Array method: ravel | 3 elements | 100.2 | 79.0 | 1.268× |
| Array method: reshape | 3 elements | 150.9 | 114.4 | 1.319× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,629.2 | 994.5 | 1.638× |
| Array method: flatten | 3 elements | 174.0 | 88.8 | 1.959× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,813.0 | 3,009.0 | 1.267× |
| isclose | 128 × 128, strided float64, broadcast column | 51,674.2 | 39,534.8 | 1.307× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,388.0 | 19,396.7 | 1.309× |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,169.4 | 3,929.2 | 1.316× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,715.0 | 2,053.6 | 1.322× |
| allclose | 128 × 128, strided float64, broadcast column | 53,120.3 | 39,695.5 | 1.338× |
| isinf | 1,024 elements | 456.0 | 239.7 | 1.902× |
| isnan | 1,024 elements | 452.5 | 233.5 | 1.938× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Order queries: argmax | 8 × 16 float64, axis 1 | 710.0 | 651.5 | 1.090× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,963.5 | 10,113.8 | 1.578× |
| interp.periodic | 1,024 elements | 25,784.7 | 16,249.0 | 1.587× |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,648.5 | 2,067.2 | 1.765× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,447.2 | 169,069.8 | 1.789× |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.816× |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 849.8 | 451.0 | 1.884× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 110.0 | 0.955× |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 90.5 | 1.044× |
| zeros | 1,024 elements | 244.7 | 166.6 | 1.469× |
| zeros | 3 elements | 134.7 | 80.9 | 1.665× |
| ones | 1,024 elements | 769.8 | 416.0 | 1.850× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 15,226.4 | 13,710.2 | 1.111× |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,796.5 | 2,179.3 | 1.742× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,075.3 | 1,718.0 | 1.790× |
