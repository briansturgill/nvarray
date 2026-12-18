# Benchmark triage below 2.0× NumPy

170 cases to review out of 243 below the cutoff. The performance triage ignore list covers 73.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 48 | 1.047× |
| Conversion and array protocol | 25 | 0.972× |
| Column-major elementwise | 21 | 1.230× |
| Reusable output | 19 | 0.640× |
| Sorting, search and interpolation | 18 | 0.559× |
| Reductions and linear algebra | 15 | 0.590× |
| Assembly and shape | 9 | 0.990× |
| Predicates and comparisons | 7 | 1.035× |
| Creation and copy | 4 | 1.154× |
| Broadcast elementwise | 3 | 1.866× |
| Indexing and assignment | 1 | 1.031× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,945.5 | 15,222.5 | 1.047× |
| negative | 1,024 elements | 678.9 | 579.6 | 1.171× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,696.1 | 2,204.3 | 1.223× |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,038.5 | 97,355.5 | 1.233× |
| fmin | 1,024 elements | 955.8 | 715.5 | 1.336× |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,258.0 | 88,569.5 | 1.358× |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,768.8 | 11,577.0 | 1.362× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,303.4 | 2,286.0 | 1.445× |
| add | 3 elements | 420.0 | 277.7 | 1.512× |
| sqrt | 1,024 elements | 1,151.7 | 758.7 | 1.518× |
| floor | 1,024 elements | 711.8 | 467.5 | 1.523× |
| integer minimum | 1,024 elements, int64 | 798.6 | 517.3 | 1.544× |
| ceil | 1,024 elements | 729.3 | 465.8 | 1.566× |
| subtract | 3 elements | 420.6 | 267.9 | 1.570× |
| multiply | 3 elements | 426.4 | 269.4 | 1.583× |
| sqrt out | 512 elements | 780.0 | 480.0 | 1.625× |
| minimum | 1,024 elements | 785.1 | 477.7 | 1.644× |
| integer divide | 1,024 elements, int64 | 2,618.7 | 1,557.9 | 1.681× |
| trunc | 1,024 elements | 801.7 | 475.2 | 1.687× |
| maximum | 1,024 elements | 803.4 | 470.0 | 1.709× |
| divide | 1,024 elements | 984.0 | 573.4 | 1.716× |
| integer true divide | 1,024 elements, int64 | 2,763.0 | 1,600.9 | 1.726× |
| true divide | 1,024 elements | 976.1 | 561.3 | 1.739× |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.750× |
| fmax | 1,024 elements | 943.0 | 533.7 | 1.767× |
| integer absolute | 1,024 elements, int64 | 1,043.6 | 585.4 | 1.783× |
| integer abs | 1,024 elements, int64 | 1,051.8 | 587.0 | 1.792× |
| 2D vector addition | pre-existing rows | 457.5 | 253.9 | 1.802× |
| logical and | 1,024 elements | 1,523.7 | 842.8 | 1.808× |
| 3D vector addition | pre-existing rows | 465.1 | 256.4 | 1.814× |
| fmin.different | 1,024 elements | 893.0 | 490.7 | 1.820× |
| absolute | 1,024 elements | 707.2 | 385.3 | 1.835× |
| floor divide | 3 elements | 453.9 | 246.0 | 1.845× |
| 3D vector component-wise multiplication | pre-existing rows | 467.2 | 253.1 | 1.846× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.846× |
| abs | 1,024 elements | 721.2 | 385.6 | 1.870× |
| integer operator.true divide | 1,024 elements, int64 | 2,693.2 | 1,423.9 | 1.891× |
| subtract | 1,024 elements | 764.0 | 403.6 | 1.893× |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,095.0 | 1,630.0 | 1.899× |
| integer operator.absolute | 1,024 elements, int64 | 1,095.0 | 572.8 | 1.912× |
| 3D vector subtraction | pre-existing rows | 472.2 | 243.9 | 1.936× |
| 2D vector subtraction | pre-existing rows | 472.2 | 243.7 | 1.938× |
| 2D vector component-wise multiplication | pre-existing rows | 471.1 | 241.7 | 1.949× |
| integer operator.power | 1,024 elements, int64 | 2,234.1 | 1,126.6 | 1.983× |
| remainder | 1,024 elements | 15,229.5 | 7,678.4 | 1.983× |
| integer pow | 1,024 elements, int64 | 2,129.5 | 1,068.0 | 1.994× |
| integer power | 1,024 elements, int64 | 2,126.6 | 1,065.9 | 1.995× |
| multiply | 1,024 elements | 783.2 | 391.9 | 1.998× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| ascontiguousarray | 1,024 elements | 87.7 | 90.2 | 0.972× |
| asarray | 1,024 elements | 89.3 | 91.5 | 0.976× |
| ascontiguousarray | 3 elements | 89.0 | 91.0 | 0.978× |
| asarray | 3 elements | 91.5 | 93.5 | 0.979× |
| Array method: tobytes | 1,024 elements | 247.4 | 241.5 | 1.024× |
| Array method: tobytes | 3 elements | 103.8 | 98.7 | 1.052× |
| Array method: tolist | 3 elements | 135.9 | 122.6 | 1.108× |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,502.5 | 80,399.5 | 1.113× |
| Array method: tolist | 1,024 elements | 17,133.0 | 15,100.0 | 1.135× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,273.5 | 67,018.0 | 1.138× |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.154× |
| Array protocol: reversed | 3 int64 elements | 333.0 | 284.4 | 1.171× |
| Arguments: asarray copy | 8 × 3, float64 | 138.3 | 118.0 | 1.172× |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 174.5 | 1.209× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,390.2 | 57,652.5 | 1.221× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,661.2 | 45,965.0 | 1.233× |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.0 | 129.7 | 1.326× |
| float64 | scalar 3 | 134.0 | 100.0 | 1.340× |
| float64 | scalar 1,024 | 136.0 | 100.3 | 1.356× |
| iterable | 3 elements | 136.8 | 84.8 | 1.613× |
| iterable | 1,024 elements | 139.5 | 84.3 | 1.655× |
| size | 1,024 elements | 250.5 | 136.8 | 1.831× |
| size | 3 elements | 253.0 | 136.5 | 1.853× |
| Arguments: tobytes order | 512 × 3, float64 | 1,305.0 | 660.0 | 1.977× |
| Arguments: empty like shape | 8 × 3, float64 | 426.8 | 214.5 | 1.990× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: logical and | 128 × 256, float64, transposed | 32,072.0 | 26,070.6 | 1.230× |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 28,010.0 | 20,827.5 | 1.345× |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 31,040.8 | 21,289.1 | 1.458× |
| Column-major output: logical or | 128 × 256, float64, transposed | 28,168.3 | 18,965.7 | 1.485× |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 20,972.1 | 13,886.8 | 1.510× |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,969.3 | 14,156.8 | 1.552× |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 11,986.5 | 7,218.9 | 1.660× |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 42,359.2 | 24,913.1 | 1.700× |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 538.3 | 314.0 | 1.714× |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 15,133.8 | 8,552.8 | 1.769× |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,967.0 | 24,128.4 | 1.781× |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 542.5 | 300.7 | 1.804× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 581.5 | 318.5 | 1.826× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 489.3 | 266.5 | 1.836× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 493.5 | 268.5 | 1.838× |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,438.2 | 6,646.3 | 1.871× |
| Column-major output: divide | 128 × 256, float64, transposed | 15,960.1 | 8,471.7 | 1.884× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 558.5 | 290.8 | 1.921× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 531.0 | 267.8 | 1.983× |
| Column-major output: logical and | 16 × 8, float64, transposed | 676.3 | 339.2 | 1.994× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 530.2 | 265.7 | 1.995× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,505.0 | 49,212.5 | 0.640× |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,572.3 | 38,030.2 | 0.830× |
| Output reuse: clip | 512 × 3, float64 | 2,895.0 | 3,146.5 | 0.920× |
| Output reuse: nanmin across rows | 512 × 64, float64 | 60,219.8 | 49,578.3 | 1.215× |
| Output reuse: sqrt | 512 × 3, float64 | 1,624.7 | 1,240.3 | 1.310× |
| Output reuse: ceil | 512 × 3, float64 | 780.5 | 590.5 | 1.322× |
| Output reuse: trunc | 512 × 3, float64 | 770.8 | 582.5 | 1.323× |
| Output reuse: floor | 512 × 3, float64 | 805.0 | 589.5 | 1.366× |
| Output reuse: nanmax across rows | 512 × 64, float64 | 60,204.8 | 40,627.8 | 1.482× |
| Output reuse: divide | 512 × 3, float64 | 1,473.0 | 894.5 | 1.647× |
| Output reuse: signbit | 512 × 3, float64 | 626.8 | 375.3 | 1.670× |
| Output reuse: divmod | 8 × 3, float64 | 1,694.0 | 886.5 | 1.911× |
| Output reuse: remainder | 512 × 3, float64 | 23,464.3 | 12,233.8 | 1.918× |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 84,967.0 | 44,040.7 | 1.929× |
| Output reuse: negative | 512 × 3, float64 | 762.2 | 394.0 | 1.935× |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,110.2 | 572.5 | 1.939× |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,393.2 | 11,539.7 | 1.941× |
| Output reuse: floor divide | 8 × 3, float64 | 958.5 | 484.2 | 1.980× |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 89,235.0 | 44,720.5 | 1.995× |

## Sorting, search and interpolation

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,572.0 | 15,323.7 | 0.559× |
| sort | 16 × 64, finite float64, strided axis 0 | 10,385.2 | 15,297.0 | 0.679× |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,907.0 | 15,338.0 | 0.776× |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,342.5 | 15,316.8 | 1.132× |
| Order queries: argmin | 256 × 128 float64, reversed | 21,622.5 | 18,163.0 | 1.190× |
| sort | 16 × 64, bool, strided axis 0 | 14,607.5 | 11,118.7 | 1.314× |
| argsort | 16 × 64, bool, strided axis 0 | 14,146.8 | 10,552.0 | 1.341× |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,177.5 | 766.3 | 1.537× |
| argsort | 64 × 64, bool, strided axis 0 | 27,325.7 | 17,558.7 | 1.556× |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,975.5 | 4,604.0 | 1.732× |
| sort | 256 × 64, finite float64, strided axis 0 | 456,489.0 | 259,748.5 | 1.757× |
| sort | 256 × 64, int64, wide range, strided axis 0 | 410,145.7 | 231,338.5 | 1.773× |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,157.0 | 3,976.3 | 1.800× |
| interp.periodic | 1,024 elements | 50,688.0 | 27,910.3 | 1.816× |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 476,391.0 | 253,606.5 | 1.878× |
| interp | 128 × 128, strided float64 queries, 2 samples | 98,347.3 | 51,053.0 | 1.926× |
| interp | 128 × 128, strided float64 queries, 128 samples | 438,547.0 | 224,741.2 | 1.951× |
| argsort | 256 × 64, finite float64, strided axis 0 | 527,323.8 | 267,794.5 | 1.969× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,260.5 | 27,572.0 | 0.590× |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,184.5 | 197,305.3 | 0.609× |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,554.4 | 38,982.0 | 1.092× |
| vector norm: ord=3, axis=0 | 512 elements | 13,685.0 | 10,840.5 | 1.262× |
| vector norm: ord=-2, axis=0 | 512 elements | 13,722.0 | 10,848.8 | 1.265× |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,399.3 | 87,871.7 | 1.370× |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,167.5 | 11,283.2 | 1.433× |
| vector norm: ord=2, axis=0 | 512 elements | 2,547.3 | 1,618.7 | 1.574× |
| linalg.norm | 1,024 elements | 1,455.4 | 854.4 | 1.703× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.810× |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,518.4 | 1,917.6 | 1.835× |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.857× |
| normalize | 1,024 elements | 3,275.0 | 1,715.7 | 1.909× |
| Array method: max | 1,024 elements | 894.2 | 466.9 | 1.915× |
| Array method: min | 1,024 elements | 902.1 | 452.8 | 1.992× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: transpose | 3 elements | 266.2 | 268.8 | 0.990× |
| Array method: reshape | 1,024 elements | 214.1 | 177.2 | 1.208× |
| Array method: transpose | 1,024 elements | 276.0 | 214.3 | 1.288× |
| Array method: reshape | 3 elements | 214.1 | 157.2 | 1.362× |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,995.0 | 1,920.0 | 1.560× |
| Array method: ravel | 1,024 elements | 148.0 | 90.5 | 1.635× |
| Array method: ravel | 3 elements | 149.1 | 90.6 | 1.646× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,695.3 | 1,400.3 | 1.925× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,682.0 | 844.2 | 1.992× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| isclose | 128 × 128, strided int64, broadcast column | 75,051.8 | 72,543.2 | 1.035× |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,849.4 | 3,126.7 | 1.231× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 31,242.1 | 21,156.4 | 1.477× |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,245.3 | 3,975.5 | 1.571× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,281.8 | 3,778.1 | 1.663× |
| isfinite | 1,024 elements | 778.0 | 426.8 | 1.823× |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,123.3 | 2,197.0 | 1.877× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.154× |
| Arguments: array copy | 8 × 3, float64 | 142.5 | 118.5 | 1.203× |
| zeros | 3 elements | 188.2 | 102.7 | 1.833× |
| zeros | 1,024 elements | 331.6 | 180.8 | 1.834× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,704.3 | 1,985.5 | 1.866× |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,749.6 | 1,966.0 | 1.907× |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,692.2 | 1,877.3 | 1.967× |

## Indexing and assignment

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,794.8 | 23,085.0 | 1.031× |
