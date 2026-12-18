# Benchmark triage below 2.0× NumPy

224 cases to review out of 354 below the cutoff. The performance triage ignore list covers 130.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Column-major elementwise | 46 | 1.068× |
| Other elementwise and scalar operations | 34 | 1.118× |
| Conversion and array protocol | 30 | 0.920× |
| Broadcast elementwise | 26 | 1.643× |
| Reusable output | 26 | 1.020× |
| Reductions and linear algebra | 15 | 1.316× |
| Predicates and comparisons | 11 | 1.286× |
| Reversed-row elementwise | 11 | 1.719× |
| Assembly and shape | 10 | 1.065× |
| Sorting, search and interpolation | 7 | 1.116× |
| Creation and copy | 5 | 1.100× |
| Indexing and assignment | 3 | 1.041× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: square | 128 × 256, float64, transposed | 5,945.9 | 5,569.9 | 1.068× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,890.1 | 5,234.3 | 1.125× |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,670.7 | 4,442.5 | 1.276× |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,615.5 | 6,308.4 | 1.366× |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,514.7 | 6,100.7 | 1.396× |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,934.0 | 6,273.7 | 1.424× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 331.0 | 232.3 | 1.425× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 304.0 | 208.8 | 1.456× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 333.0 | 228.0 | 1.461× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,613.9 | 5,745.2 | 1.499× |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,685.4 | 5,663.8 | 1.533× |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,118.7 | 5,866.2 | 1.554× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,580.3 | 3,496.4 | 1.596× |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,717.8 | 5,449.2 | 1.600× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 328.0 | 201.5 | 1.628× |
| Column-major output: divide | 128 × 256, float64, transposed | 8,894.9 | 5,443.7 | 1.634× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,717.7 | 3,471.4 | 1.647× |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,395.6 | 5,065.4 | 1.657× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,720.9 | 3,451.2 | 1.658× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,565.1 | 5,124.0 | 1.672× |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,819.6 | 6,348.4 | 1.704× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 324.3 | 189.2 | 1.714× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 325.7 | 189.8 | 1.716× |
| Column-major output: negative | 128 × 256, float64, transposed | 6,057.4 | 3,472.3 | 1.744× |
| Column-major output: invert | 128 × 256, int64, transposed | 5,873.7 | 3,339.0 | 1.759× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 317.5 | 179.0 | 1.774× |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,402.6 | 4,693.3 | 1.790× |
| Column-major output: floor | 128 × 256, float64, transposed | 5,939.8 | 3,293.2 | 1.804× |
| Column-major output: square | 16 × 8, float64, transposed | 342.0 | 189.0 | 1.810× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 293.2 | 161.8 | 1.812× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 292.0 | 159.8 | 1.827× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 311.3 | 169.0 | 1.842× |
| Column-major output: add | 16 × 8, float64, transposed | 377.0 | 204.3 | 1.845× |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,304.7 | 4,486.4 | 1.851× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 298.7 | 161.0 | 1.855× |
| Column-major output: multiply | 16 × 8, float64, transposed | 378.5 | 201.8 | 1.876× |
| Column-major output: subtract | 16 × 8, float64, transposed | 380.0 | 202.3 | 1.878× |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,000.0 | 3,184.6 | 1.884× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 332.2 | 175.7 | 1.891× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 325.8 | 170.7 | 1.909× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 327.8 | 171.0 | 1.917× |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,705.8 | 4,510.9 | 1.930× |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 375.0 | 191.5 | 1.958× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 339.2 | 172.8 | 1.963× |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,211.5 | 5,690.3 | 1.970× |
| Column-major output: add | 128 × 256, float64, transposed | 8,825.7 | 4,464.5 | 1.977× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,373.9 | 1,228.7 | 1.118× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,622.5 | 1,247.0 | 1.301× |
| negative | 1,024 elements | 434.1 | 311.5 | 1.394× |
| integer add | 1,024 elements, int64 | 492.5 | 323.1 | 1.524× |
| absolute | 1,024 elements | 451.6 | 290.4 | 1.555× |
| sqrt | 1,024 elements | 630.6 | 402.0 | 1.569× |
| integer operator.add | 1,024 elements, int64 | 495.8 | 306.7 | 1.617× |
| abs | 1,024 elements | 504.2 | 303.5 | 1.661× |
| integer floor divide | 3 elements, int64 | 278.0 | 161.0 | 1.727× |
| sqrt out | 512 elements | 460.0 | 260.0 | 1.769× |
| integer minimum | 1,024 elements, int64 | 537.5 | 302.0 | 1.780× |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 870.0 | 1.793× |
| add | 1,024 elements | 505.0 | 280.8 | 1.798× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.800× |
| integer maximum | 1,024 elements, int64 | 550.0 | 302.4 | 1.819× |
| multiply | 1,024 elements | 504.1 | 275.0 | 1.833× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.833× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.857× |
| integer remainder | 3 elements, int64 | 267.1 | 143.3 | 1.864× |
| integer mod | 3 elements, int64 | 270.6 | 144.2 | 1.877× |
| Arguments: round decimals | 8 × 3, float64 | 1,533.0 | 816.0 | 1.879× |
| Arguments: divmod partial out | 8 × 3, float64 | 966.3 | 512.5 | 1.885× |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.889× |
| copysign | 1,024 elements | 791.5 | 418.7 | 1.890× |
| square | 3 elements | 277.3 | 146.0 | 1.899× |
| 2D vector component-wise division | pre-existing rows | 279.8 | 146.2 | 1.914× |
| subtract | 1,024 elements | 556.6 | 289.8 | 1.921× |
| divmod | 1,024 elements | 7,977.4 | 4,085.6 | 1.953× |
| maximum | 1,024 elements | 505.7 | 258.5 | 1.956× |
| minimum | 1,024 elements | 508.4 | 259.6 | 1.958× |
| right shift | 1,024 elements | 534.8 | 271.4 | 1.971× |
| true divide | 1,024 elements | 500.7 | 253.5 | 1.975× |
| square | 1,024 elements | 463.0 | 231.8 | 1.997× |
| divide | 1,024 elements | 508.5 | 254.3 | 2.000× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 3 elements | 78.5 | 85.3 | 0.920× |
| asarray | 1,024 elements | 78.8 | 85.0 | 0.927× |
| ascontiguousarray | 3 elements | 78.8 | 83.2 | 0.947× |
| ascontiguousarray | 1,024 elements | 79.0 | 83.0 | 0.952× |
| Array method: tobytes | 1,024 elements | 197.3 | 193.1 | 1.022× |
| Array method: tolist | 3 elements | 101.4 | 95.6 | 1.061× |
| Array method: tobytes | 3 elements | 81.7 | 75.4 | 1.084× |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.100× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,379.7 | 46,128.7 | 1.114× |
| Arguments: asarray copy | 8 × 3, float64 | 95.0 | 84.5 | 1.124× |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,713.8 | 50,008.3 | 1.134× |
| Array method: tolist | 1,024 elements | 11,567.5 | 9,959.4 | 1.161× |
| Array protocol: reversed | 3 int64 elements | 217.2 | 185.5 | 1.171× |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.0 | 100.0 | 1.190× |
| Array method: tolist.rows | 3 × 3 float64 | 164.5 | 138.0 | 1.192× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 50,183.7 | 38,384.8 | 1.307× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,131.2 | 39,667.0 | 1.314× |
| float64 | scalar 3 | 115.5 | 83.5 | 1.383× |
| float64 | scalar 1,024 | 116.3 | 83.5 | 1.393× |
| iterable | 1,024 elements | 115.8 | 75.2 | 1.540× |
| iterable | 3 elements | 118.3 | 75.7 | 1.563× |
| frombuffer.writable | 1,024 elements | 169.5 | 103.3 | 1.641× |
| frombuffer.writable | 3 elements | 171.2 | 104.2 | 1.643× |
| frombuffer | 3 elements | 172.0 | 100.8 | 1.706× |
| frombuffer | 1,024 elements | 170.8 | 99.5 | 1.717× |
| size | 3 elements | 189.7 | 104.0 | 1.824× |
| size | 1,024 elements | 189.5 | 102.3 | 1.852× |
| isscalar | 3 elements | 467.5 | 251.3 | 1.860× |
| isscalar | 1,024 elements | 478.8 | 254.7 | 1.880× |
| Array protocol: unpickle | 1,024 int64 elements | 2,368.5 | 1,205.7 | 1.964× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,054.7 | 1,250.8 | 1.643× |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.8 | 1,185.9 | 1.643× |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,962.5 | 1,191.4 | 1.647× |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,959.8 | 1,185.2 | 1.654× |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.8 | 1,183.6 | 1.654× |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.0 | 1,197.3 | 1.663× |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,137.1 | 1,173.4 | 1.821× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,132.8 | 1,155.5 | 1.846× |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,136.7 | 1,155.5 | 1.849× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 425.8 | 1.860× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 846.1 | 452.0 | 1.872× |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.1 | 1,173.8 | 1.892× |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 848.4 | 444.5 | 1.909× |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 808.6 | 423.4 | 1.910× |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 824.6 | 431.2 | 1.912× |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 844.5 | 435.2 | 1.940× |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.1 | 1,182.4 | 1.955× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 849.2 | 430.1 | 1.974× |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,369.9 | 1,198.4 | 1.978× |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,016.4 | 1,019.5 | 1.978× |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,248.8 | 1,135.9 | 1.980× |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.3 | 1,136.3 | 1.982× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.0 | 1,135.5 | 1.983× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,258.6 | 1,138.7 | 1.983× |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 852.3 | 428.9 | 1.987× |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,412.9 | 1,210.5 | 1.993× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,525.0 | 10,320.3 | 1.020× |
| Output reuse: clip | 512 × 3, float64 | 2,379.7 | 2,241.0 | 1.062× |
| Output reuse: add | 1,024 elements, packed float64 | 454.8 | 405.5 | 1.122× |
| Output reuse: maximum | 512 × 3, float64 | 873.5 | 661.0 | 1.321× |
| Output reuse: minimum | 512 × 3, float64 | 873.0 | 660.5 | 1.322× |
| Output reuse: sqrt | 512 × 3, float64 | 731.3 | 537.3 | 1.361× |
| Output reuse: add | 32,768 elements, packed float64 | 8,462.4 | 5,254.1 | 1.611× |
| Output reuse: rint | 512 × 3, float64 | 394.5 | 235.5 | 1.675× |
| Output reuse: square | 512 × 3, float64 | 399.8 | 234.5 | 1.705× |
| Output reuse: amax | 512 × 3, float64 | 9,266.8 | 5,238.5 | 1.769× |
| Output reuse: divmod | 8 × 3, float64 | 869.0 | 489.7 | 1.775× |
| Output reuse: floor | 512 × 3, float64 | 400.8 | 217.0 | 1.847× |
| Output reuse: divide | 512 × 3, float64 | 658.7 | 352.0 | 1.871× |
| Output reuse: ceil | 512 × 3, float64 | 400.5 | 213.8 | 1.873× |
| Output reuse: amin | 512 × 3, float64 | 9,278.0 | 4,941.7 | 1.877× |
| Output reuse: negative | 512 × 3, float64 | 401.0 | 213.3 | 1.880× |
| Output reuse: abs | 512 × 3, float64 | 403.0 | 212.8 | 1.894× |
| Output reuse: trunc | 512 × 3, float64 | 402.3 | 208.5 | 1.929× |
| Output reuse: greater | 512 × 3, float64 | 738.3 | 382.3 | 1.931× |
| Output reuse: isfinite | 512 × 3, float64 | 373.5 | 192.3 | 1.942× |
| Output reuse: less | 512 × 3, float64 | 742.2 | 380.2 | 1.952× |
| Output reuse: equal | 512 × 3, float64 | 742.0 | 379.0 | 1.958× |
| Output reuse: less equal | 512 × 3, float64 | 744.0 | 380.0 | 1.958× |
| Output reuse: greater equal | 512 × 3, float64 | 744.8 | 379.7 | 1.962× |
| Output reuse: square | 8 × 3, float64 | 211.5 | 107.5 | 1.967× |
| Output reuse: not equal | 512 × 3, float64 | 750.0 | 380.5 | 1.971× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,758.3 | 20,340.5 | 1.316× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,653.2 | 151,104.8 | 1.401× |
| vector norm: ord=-2, axis=0 | 512 elements | 7,080.8 | 4,976.5 | 1.423× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,409.1 | 12,008.9 | 1.450× |
| vector norm: ord=3, axis=0 | 512 elements | 6,332.8 | 4,186.3 | 1.513× |
| vector norm: ord=1, axis=0 | 512 elements | 1,425.0 | 773.3 | 1.843× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.857× |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,596.5 | 7,835.0 | 1.863× |
| Array method: prod | 1,024 elements | 1,745.7 | 925.0 | 1.887× |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.1 | 5,600.0 | 1.893× |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.917× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.923× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.923× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.929× |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,200.0 | 1.958× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,686.7 | 2,089.2 | 1.286× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,508.8 | 19,719.2 | 1.294× |
| isclose | 128 × 128, strided float64, broadcast column | 52,884.2 | 40,387.0 | 1.309× |
| allclose | 128 × 128, strided float64, broadcast column | 57,011.2 | 41,914.0 | 1.360× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,904.7 | 2,275.2 | 1.716× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,973.6 | 2,262.2 | 1.757× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,834.7 | 2,032.1 | 1.887× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,922.4 | 2,074.7 | 1.891× |
| isinf | 1,024 elements | 457.7 | 235.3 | 1.945× |
| isnan | 1,024 elements | 459.3 | 234.5 | 1.959× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,193.2 | 2,619.6 | 1.982× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 673.0 | 391.4 | 1.719× |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 945.7 | 541.4 | 1.747× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 700.8 | 385.9 | 1.816× |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.5 | 364.8 | 1.879× |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,942.2 | 1,027.3 | 1.891× |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 675.4 | 357.0 | 1.892× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,015.2 | 535.5 | 1.896× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.0 | 387.5 | 1.917× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 732.0 | 376.2 | 1.946× |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,954.3 | 991.0 | 1.972× |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 703.1 | 351.6 | 2.000× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 176.0 | 165.3 | 1.065× |
| Array method: transpose | 1,024 elements | 171.2 | 152.7 | 1.121× |
| Array method: reshape | 1,024 elements | 154.1 | 129.0 | 1.195× |
| Array method: ravel | 3 elements | 98.4 | 76.4 | 1.288× |
| Array method: ravel | 1,024 elements | 99.4 | 76.9 | 1.293× |
| Array method: reshape | 3 elements | 169.0 | 118.5 | 1.426× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,837.8 | 1,166.5 | 1.575× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,027.8 | 525.5 | 1.956× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,070.0 | 546.2 | 1.959× |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 940.0 | 1.979× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Order queries: argmax | 8 × 16 float64, axis 1 | 728.3 | 652.8 | 1.116× |
| interp.periodic | 1,024 elements | 26,544.7 | 16,483.5 | 1.610× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,126.5 | 9,819.2 | 1.642× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 309,841.5 | 171,602.2 | 1.806× |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,834.5 | 2,123.3 | 1.806× |
| Arguments: searchsorted right | 512 elements | 720.0 | 380.0 | 1.895× |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 859.0 | 451.5 | 1.903× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.100× |
| Arguments: array copy | 8 × 3, float64 | 96.0 | 85.5 | 1.123× |
| zeros | 1,024 elements | 246.4 | 164.9 | 1.494× |
| zeros | 3 elements | 135.4 | 80.4 | 1.684× |
| ones | 1,024 elements | 816.6 | 421.5 | 1.937× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,987.1 | 14,399.1 | 1.041× |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,817.7 | 2,193.3 | 1.741× |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,136.8 | 1,711.0 | 1.833× |
