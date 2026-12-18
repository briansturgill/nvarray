# Benchmark triage below 2.0× NumPy

160 cases to review out of 237 below the cutoff. The performance triage ignore list covers 77.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 44 | 1.200× |
| Conversion and array protocol | 24 | 0.755× |
| Reusable output | 20 | 1.284× |
| Column-major elementwise | 18 | 1.142× |
| Reductions and linear algebra | 14 | 1.088× |
| Sorting, search and interpolation | 12 | 1.269× |
| Assembly and shape | 9 | 1.202× |
| Predicates and comparisons | 8 | 1.197× |
| Broadcast elementwise | 5 | 1.728× |
| Creation and copy | 4 | 0.740× |
| Indexing and assignment | 2 | 1.917× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,209.6 | 2,675.0 | 1.200× |
| negative | 1,024 elements | 966.3 | 767.1 | 1.260× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 127,162.5 | 93,288.2 | 1.363× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,904.8 | 12,079.0 | 1.400× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 4,018.6 | 2,792.8 | 1.439× |
| sqrt out | 512 elements | 940.0 | 620.0 | 1.516× |
| sqrt | 1,024 elements | 1,739.5 | 1,145.7 | 1.518× |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,530.7 | 10,722.3 | 1.542× |
| floor | 1,024 elements | 1,003.0 | 649.5 | 1.544× |
| add | 3 elements | 574.2 | 364.7 | 1.574× |
| subtract | 3 elements | 475.8 | 298.4 | 1.595× |
| multiply | 3 elements | 570.9 | 353.4 | 1.615× |
| in-place floor divide | 1,024 elements | 2,450.0 | 1,500.0 | 1.633× |
| ceil | 1,024 elements | 1,008.3 | 616.9 | 1.634× |
| trunc | 1,024 elements | 864.3 | 519.5 | 1.664× |
| integer maximum | 1,024 elements, int64 | 952.6 | 572.3 | 1.665× |
| integer absolute | 1,024 elements, int64 | 1,200.1 | 714.3 | 1.680× |
| integer operator.absolute | 1,024 elements, int64 | 1,196.2 | 691.7 | 1.729× |
| fmax | 1,024 elements | 948.7 | 540.0 | 1.757× |
| integer divide | 1,024 elements, int64 | 2,994.9 | 1,687.6 | 1.775× |
| integer abs | 1,024 elements, int64 | 1,225.0 | 677.5 | 1.808× |
| logical and | 1,024 elements | 2,133.0 | 1,178.2 | 1.810× |
| 3D vector addition | pre-existing rows | 521.9 | 287.4 | 1.816× |
| 2D vector addition | pre-existing rows | 516.7 | 283.8 | 1.821× |
| integer operator.true divide | 1,024 elements, int64 | 3,071.7 | 1,686.9 | 1.821× |
| Arguments: round decimals | 8 × 3, float64 | 2,684.5 | 1,460.0 | 1.839× |
| divide | 1,024 elements | 1,457.8 | 791.4 | 1.842× |
| fmin.different | 1,024 elements | 947.7 | 514.2 | 1.843× |
| true divide | 1,024 elements | 1,456.4 | 788.9 | 1.846× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.867× |
| abs | 1,024 elements | 834.2 | 446.3 | 1.869× |
| integer true divide | 1,024 elements, int64 | 3,169.4 | 1,689.0 | 1.876× |
| absolute | 1,024 elements | 829.8 | 441.9 | 1.878× |
| maximum | 1,024 elements | 1,195.7 | 633.3 | 1.888× |
| 2D vector component-wise multiplication | pre-existing rows | 523.6 | 271.7 | 1.927× |
| remainder | 1,024 elements | 16,869.0 | 8,700.9 | 1.939× |
| mod | 1,024 elements | 20,457.5 | 10,496.0 | 1.949× |
| 2D vector subtraction | pre-existing rows | 535.9 | 274.9 | 1.949× |
| 3D vector component-wise multiplication | pre-existing rows | 536.4 | 275.1 | 1.950× |
| 3D vector subtraction | pre-existing rows | 543.5 | 278.0 | 1.955× |
| integer power | 1,024 elements, int64 | 2,419.0 | 1,230.4 | 1.966× |
| square | 3 elements | 588.5 | 299.2 | 1.967× |
| integer operator.power | 1,024 elements, int64 | 2,579.6 | 1,302.6 | 1.980× |
| floor divide | 3 elements | 648.8 | 326.8 | 1.985× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 102.5 | 135.7 | 0.755× |
| ascontiguousarray | 3 elements | 100.2 | 100.2 | 1.000× |
| Array method: tobytes | 3 elements | 111.6 | 111.1 | 1.005× |
| Array method: tobytes | 1,024 elements | 298.2 | 285.2 | 1.046× |
| Array method: tolist | 3 elements | 152.4 | 139.0 | 1.096× |
| Array method: tolist.rows | 1,024 × 3 float64 | 93,066.7 | 82,627.2 | 1.126× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 81,666.7 | 70,505.7 | 1.158× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,249.3 | 61,514.5 | 1.175× |
| Array method: tolist | 1,024 elements | 19,784.0 | 16,803.0 | 1.177× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,582.5 | 49,564.3 | 1.182× |
| Arguments: asarray copy | 8 × 3, float64 | 160.5 | 135.0 | 1.189× |
| Array method: tolist.rows | 3 × 3 float64 | 217.0 | 181.2 | 1.198× |
| Arguments: asarray copy | 512 × 3, float64 | 185.0 | 150.0 | 1.233× |
| ascontiguousarray | 1,024 elements | 133.3 | 104.7 | 1.273× |
| Array protocol: reversed | 3 int64 elements | 457.1 | 358.5 | 1.275× |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 136.5 | 1.319× |
| float64 | scalar 3 | 138.8 | 95.8 | 1.449× |
| float64 | scalar 1,024 | 139.5 | 95.8 | 1.456× |
| asarray | 3 elements | 150.2 | 100.5 | 1.495× |
| iterable | 3 elements | 211.7 | 134.2 | 1.577× |
| iterable | 1,024 elements | 243.0 | 135.5 | 1.793× |
| size | 3 elements | 436.7 | 243.0 | 1.797× |
| Arguments: tobytes order | 512 × 3, float64 | 1,460.0 | 790.0 | 1.848× |
| size | 1,024 elements | 448.0 | 242.0 | 1.851× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: floor | 512 × 3, float64 | 827.5 | 644.3 | 1.284× |
| Output reuse: ceil | 512 × 3, float64 | 824.3 | 637.0 | 1.294× |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,635.2 | 25,016.2 | 1.305× |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,629.7 | 24,899.2 | 1.310× |
| Output reuse: sqrt | 512 × 3, float64 | 1,800.2 | 1,369.7 | 1.314× |
| Output reuse: trunc | 512 × 3, float64 | 843.0 | 625.2 | 1.348× |
| Output reuse: clip | 512 × 3, float64 | 3,320.5 | 2,452.3 | 1.354× |
| Output reuse: signbit | 512 × 3, float64 | 667.5 | 406.0 | 1.644× |
| Output reuse: divide | 512 × 3, float64 | 1,624.5 | 985.8 | 1.648× |
| Output reuse: rint | 512 × 3, float64 | 829.8 | 483.0 | 1.718× |
| Output reuse: remainder | 512 × 3, float64 | 24,828.0 | 13,542.0 | 1.833× |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,251.3 | 663.7 | 1.885× |
| Output reuse: negative | 512 × 3, float64 | 849.2 | 448.0 | 1.896× |
| Output reuse: divmod | 8 × 3, float64 | 1,861.0 | 976.5 | 1.906× |
| Output reuse: sum Boolean rows | 512 × 64, bool | 50,975.2 | 26,362.5 | 1.934× |
| Output reuse: abs | 512 × 3, float64 | 882.3 | 449.5 | 1.963× |
| Output reuse: isfinite | 512 × 3, float64 | 734.5 | 374.0 | 1.964× |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 375.0 | 1.973× |
| Output reuse: floor divide | 8 × 3, float64 | 1,152.8 | 579.5 | 1.989× |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 24,543.0 | 12,284.2 | 1.998× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: logical and | 128 × 256, float64, transposed | 42,979.4 | 37,638.9 | 1.142× |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 30,541.1 | 22,642.8 | 1.349× |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 23,114.5 | 15,598.0 | 1.482× |
| Column-major output: divide | 128 × 256, float64, transposed | 20,910.3 | 13,995.2 | 1.494× |
| Column-major output: logical or | 128 × 256, float64, transposed | 31,923.5 | 21,030.5 | 1.518× |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 34,342.7 | 22,439.0 | 1.530× |
| Column-major output: logical not | 128 × 256, float64, transposed | 24,451.1 | 15,959.7 | 1.532× |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 46,694.6 | 29,819.3 | 1.566× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 15,768.8 | 9,285.7 | 1.698× |
| Column-major output: logical xor | 128 × 256, float64, transposed | 49,166.2 | 28,908.8 | 1.701× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 528.5 | 299.7 | 1.763× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 590.7 | 325.5 | 1.815× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 537.3 | 294.5 | 1.824× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 627.0 | 343.2 | 1.827× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 588.3 | 311.3 | 1.890× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 661.0 | 338.5 | 1.953× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 650.8 | 330.0 | 1.972× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 648.7 | 327.0 | 1.984× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| linalg.norm | 32 × 64, float64, ord=2.5 | 45,820.2 | 42,118.3 | 1.088× |
| vector norm: ord=-2, axis=0 | 512 elements | 15,457.2 | 12,597.0 | 1.227× |
| vector norm: ord=3, axis=0 | 512 elements | 15,868.7 | 12,597.5 | 1.260× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 127,030.3 | 92,952.5 | 1.367× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,736.7 | 11,907.0 | 1.406× |
| vector norm: ord=2, axis=0 | 512 elements | 2,956.2 | 1,889.2 | 1.565× |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,909.7 | 10,557.5 | 1.602× |
| linalg.norm | 1,024 elements | 2,139.8 | 1,174.2 | 1.822× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,500.0 | 1.840× |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,252.7 | 2,239.8 | 1.899× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 3,100.0 | 1.919× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,500.0 | 1.920× |
| Array method: min | 1,024 elements | 1,043.7 | 534.8 | 1.952× |
| Array method: max | 1,024 elements | 1,038.2 | 524.3 | 1.980× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| sort | 16 × 64, bool, strided axis 0 | 15,000.2 | 11,819.3 | 1.269× |
| argsort | 16 × 64, bool, strided axis 0 | 15,673.3 | 11,744.0 | 1.335× |
| Order queries: argmin | 256 × 128 float64, reversed | 37,522.2 | 28,072.2 | 1.337× |
| argsort | 64 × 64, bool, strided axis 0 | 30,709.0 | 20,286.0 | 1.514× |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,805.7 | 1,143.8 | 1.579× |
| sort | 256 × 64, finite float64, strided axis 0 | 510,168.8 | 307,859.2 | 1.657× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 25,039.2 | 15,074.2 | 1.661× |
| interp.periodic | 1,024 elements | 52,115.3 | 29,524.3 | 1.765× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 457,558.0 | 257,242.7 | 1.779× |
| argsort | 256 × 64, finite float64, strided axis 0 | 550,087.7 | 292,883.2 | 1.878× |
| interp | 128 × 128, strided float64 queries, 2 samples | 104,134.7 | 55,131.5 | 1.889× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 516,957.0 | 271,668.0 | 1.903× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 263.7 | 219.3 | 1.202× |
| Array method: reshape | 1,024 elements | 249.8 | 201.5 | 1.240× |
| Array method: transpose | 1,024 elements | 271.3 | 208.7 | 1.300× |
| Array method: reshape | 3 elements | 253.4 | 182.6 | 1.388× |
| Array method: ravel | 1,024 elements | 168.9 | 106.7 | 1.583× |
| Array method: ravel | 3 elements | 167.6 | 102.7 | 1.632× |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,690.0 | 2,160.0 | 1.708× |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,144.3 | 3,138.5 | 1.958× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 4,076.0 | 2,075.0 | 1.964× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 32,623.9 | 27,246.5 | 1.197× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,143.7 | 3,288.1 | 1.260× |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,812.7 | 7,967.2 | 1.357× |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,224.8 | 4,145.2 | 1.502× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,403.2 | 3,686.7 | 1.737× |
| isfinite | 1,024 elements | 1,162.7 | 630.0 | 1.846× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,301.8 | 2,299.8 | 1.871× |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,645.3 | 5,450.2 | 1.953× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,956.6 | 2,289.1 | 1.728× |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,128.5 | 2,255.1 | 1.831× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,921.1 | 2,098.0 | 1.869× |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.8 | 2,062.5 | 1.902× |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,661.7 | 1,848.8 | 1.981× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 8 × 3, float64 | 163.0 | 220.2 | 0.740× |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 150.0 | 1.267× |
| zeros | 1,024 elements | 369.7 | 209.2 | 1.767× |
| zeros | 3 elements | 214.3 | 112.0 | 1.913× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 860.9 | 449.2 | 1.917× |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,211.2 | 2,657.5 | 1.961× |
