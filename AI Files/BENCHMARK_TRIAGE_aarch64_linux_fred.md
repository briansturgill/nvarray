# Benchmark triage below 2.0× NumPy

200 cases to review out of 323 below the cutoff. The performance triage ignore list covers 123.

Ratios use the median NumPy and native times across 2 unchanged-build full runs.

| Group | Cases | Worst NumPy / nvarray ratio |
| --- | ---: | ---: |
| Other elementwise and scalar operations | 60 | 1.137× |
| Column-major elementwise | 43 | 1.730× |
| Conversion and array protocol | 29 | 0.939× |
| Assembly and shape | 19 | 1.140× |
| Broadcast elementwise | 13 | 1.628× |
| Reductions and linear algebra | 10 | 0.857× |
| Reversed-row elementwise | 9 | 1.785× |
| Creation and copy | 7 | 1.071× |
| Predicates and comparisons | 7 | 1.383× |
| Reusable output | 3 | 1.368× |

## Other elementwise and scalar operations

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| bitwise and | 1,024 elements | 425.8 | 374.4 | 1.137× |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,026.7 | 879.8 | 1.167× |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,165.6 | 897.0 | 1.299× |
| in-place power | 3 elements | 806.0 | 604.5 | 1.333× |
| integer abs | 1,024 elements, int64 | 407.8 | 289.4 | 1.409× |
| true divide | 3 elements | 215.6 | 143.9 | 1.497× |
| in-place bitwise xor | 3 elements | 907.0 | 604.5 | 1.501× |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 909.5 | 605.5 | 1.502× |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,009.5 | 655.2 | 1.541× |
| in-place bitwise and | 3 elements | 931.8 | 604.5 | 1.541× |
| sqrt | 1,024 elements | 517.5 | 334.9 | 1.545× |
| in-place power | 1,024 elements | 1,108.5 | 705.5 | 1.571× |
| sqrt out | 512 elements | 437.6 | 278.5 | 1.571× |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,111.5 | 707.0 | 1.572× |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,112.0 | 707.2 | 1.572× |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,516.0 | 960.2 | 1.579× |
| in-place mod | 3 elements | 956.5 | 604.5 | 1.582× |
| in-place bitwise or | 3 elements | 956.5 | 604.5 | 1.582× |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 959.4 | 606.0 | 1.583× |
| in-place left shift | 3 elements | 956.8 | 604.0 | 1.584× |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,615.5 | 1,009.5 | 1.600× |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 985.8 | 606.0 | 1.627× |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,668.5 | 1,011.0 | 1.650× |
| in-place right shift | 3 elements | 1,007.2 | 604.5 | 1.666× |
| in-place floor divide | 3 elements | 1,007.5 | 604.5 | 1.667× |
| fmax | 1,024 elements | 426.7 | 251.1 | 1.700× |
| in-place bitwise xor | 1,024 elements | 1,209.0 | 706.0 | 1.713× |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,212.5 | 707.5 | 1.714× |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,212.0 | 707.0 | 1.714× |
| in-place bitwise and | 1,024 elements | 1,209.5 | 705.5 | 1.714× |
| in-place right shift | 1,024 elements | 1,209.5 | 705.5 | 1.714× |
| in-place left shift | 1,024 elements | 1,209.0 | 705.0 | 1.715× |
| in-place bitwise or | 1,024 elements | 1,209.0 | 705.0 | 1.715× |
| sqrt out | 8 elements | 273.5 | 156.6 | 1.746× |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,414.0 | 808.0 | 1.750× |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 808.0 | 1.750× |
| integer multiply | 1,024 elements, int64 | 554.5 | 313.9 | 1.766× |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,425.5 | 1,313.5 | 1.847× |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,313.0 | 707.5 | 1.856× |
| divide | 1,024 elements | 422.6 | 226.4 | 1.866× |
| degrees | 3 elements | 197.6 | 105.8 | 1.867× |
| rad2deg | 3 elements | 193.9 | 103.6 | 1.872× |
| true divide | 1,024 elements | 421.3 | 223.4 | 1.885× |
| radians | 3 elements | 193.1 | 101.9 | 1.894× |
| where(condition): 1d | 8 elements | 313.6 | 164.2 | 1.910× |
| integer subtract | 1,024 elements, int64 | 428.2 | 224.2 | 1.910× |
| Arguments: fmin zero out | 512 × 3, float64 | 771.0 | 403.1 | 1.913× |
| integer maximum | 1,024 elements, int64 | 410.6 | 214.1 | 1.918× |
| integer minimum | 1,024 elements, int64 | 410.6 | 213.6 | 1.923× |
| integer operator.multiply | 1,024 elements, int64 | 576.9 | 299.7 | 1.925× |
| bitwise xor | 1,024 elements | 420.1 | 216.2 | 1.943× |
| bitwise or | 1,024 elements | 416.6 | 214.2 | 1.945× |
| deg2rad | 3 elements | 204.4 | 104.8 | 1.949× |
| integer floor divide | 3 elements, int64 | 212.6 | 108.5 | 1.959× |
| where(condition): 2d | 8 × 2 | 437.6 | 221.5 | 1.976× |
| Arguments: fmax zero out | 512 × 3, float64 | 798.5 | 403.1 | 1.981× |
| minimum | 1,024 elements | 414.9 | 208.4 | 1.991× |
| maximum | 1,024 elements | 418.4 | 209.5 | 1.997× |
| integer operator.power | 3 elements, int64 | 233.6 | 116.9 | 1.998× |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,212.8 | 606.5 | 2.000× |

## Column-major elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Column-major output: absolute | 128 × 256, float64, transposed | 4,966.6 | 2,871.1 | 1.730× |
| Column-major output: divide | 16 × 8, float64, transposed | 301.7 | 170.1 | 1.774× |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 278.5 | 156.2 | 1.783× |
| Output reuse: square | 16 × 8, float64, column-major input and output | 294.2 | 164.6 | 1.788× |
| Column-major output: sqrt | 16 × 8, float64, transposed | 289.0 | 160.3 | 1.803× |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 272.9 | 151.0 | 1.807× |
| Column-major output: greater equal | 16 × 8, float64, transposed | 293.8 | 162.2 | 1.810× |
| Column-major output: less equal | 16 × 8, float64, transposed | 296.6 | 163.2 | 1.817× |
| Column-major output: equal | 16 × 8, float64, transposed | 297.0 | 161.4 | 1.840× |
| Column-major output: less | 16 × 8, float64, transposed | 298.3 | 161.8 | 1.843× |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 4,878.5 | 2,644.0 | 1.845× |
| Column-major output: greater | 16 × 8, float64, transposed | 297.1 | 160.9 | 1.847× |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 308.1 | 166.3 | 1.852× |
| Column-major output: add | 16 × 8, int64, transposed | 329.4 | 177.1 | 1.860× |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 335.4 | 179.9 | 1.865× |
| Column-major output: not equal | 16 × 8, float64, transposed | 325.9 | 174.6 | 1.867× |
| Column-major output: square | 16 × 8, float64, transposed | 308.2 | 164.6 | 1.872× |
| Column-major output: multiply | 16 × 8, float64, transposed | 304.9 | 162.4 | 1.877× |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 309.6 | 164.8 | 1.880× |
| Column-major output: negative | 16 × 8, float64, transposed | 281.8 | 149.6 | 1.884× |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 290.9 | 153.7 | 1.893× |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 318.0 | 167.9 | 1.894× |
| Column-major output: subtract | 16 × 8, float64, transposed | 307.1 | 162.0 | 1.895× |
| Output reuse: add | 16 × 8, int64, column-major input and output | 302.0 | 159.2 | 1.897× |
| Column-major output: floor | 16 × 8, float64, transposed | 281.6 | 148.3 | 1.899× |
| Column-major output: add | 16 × 8, float64, transposed | 312.0 | 164.0 | 1.902× |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 273.0 | 143.1 | 1.908× |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 4,855.1 | 2,544.8 | 1.908× |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 297.1 | 154.9 | 1.917× |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 301.3 | 156.9 | 1.920× |
| Column-major output: invert | 16 × 8, int64, transposed | 291.0 | 150.7 | 1.931× |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,109.4 | 2,640.1 | 1.935× |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 326.3 | 167.8 | 1.944× |
| Column-major output: square | 128 × 256, float64, transposed | 4,930.6 | 2,530.2 | 1.949× |
| Column-major output: logical not | 16 × 8, float64, transposed | 314.0 | 160.8 | 1.953× |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 277.9 | 141.2 | 1.968× |
| Column-major output: absolute | 16 × 8, float64, transposed | 304.0 | 153.9 | 1.975× |
| Output reuse: add | 16 × 8, float64, column-major input and output | 298.6 | 151.1 | 1.976× |
| Column-major output: negative | 128 × 256, float64, transposed | 5,041.8 | 2,547.8 | 1.979× |
| Column-major output: logical or | 16 × 8, float64, transposed | 357.5 | 180.4 | 1.981× |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 320.5 | 161.6 | 1.983× |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,092.8 | 2,551.6 | 1.996× |
| Column-major output: multiply | 128 × 256, float64, transposed | 7,510.6 | 3,760.6 | 1.997× |

## Conversion and array protocol

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| asarray | 1,024 elements | 60.0 | 64.0 | 0.939× |
| asarray | 3 elements | 59.1 | 61.1 | 0.967× |
| ascontiguousarray | 3 elements | 59.6 | 61.3 | 0.971× |
| ascontiguousarray | 1,024 elements | 59.4 | 60.5 | 0.982× |
| Array method: tolist | 3 elements | 114.1 | 110.0 | 1.037× |
| Array method: tolist.rows | 1,024 × 3 float64 | 79,094.3 | 75,230.1 | 1.051× |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,328.4 | 64,580.1 | 1.058× |
| Arguments: asarray copy | 512 × 3, float64 | 151.1 | 141.1 | 1.071× |
| Array protocol: reversed | 3 int64 elements | 237.3 | 221.3 | 1.072× |
| Array method: tobytes | 3 elements | 86.4 | 79.1 | 1.092× |
| Arguments: asarray copy | 8 × 3, float64 | 96.8 | 87.7 | 1.103× |
| Array method: tolist.rows | 3 × 3 float64 | 198.9 | 176.1 | 1.130× |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,292.6 | 61,187.2 | 1.132× |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,703.8 | 46,935.9 | 1.144× |
| Array method: tolist | 1,024 elements | 15,447.9 | 13,312.6 | 1.160× |
| Array method: tobytes | 1,024 elements | 211.1 | 181.4 | 1.164× |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.5 | 104.3 | 1.222× |
| float64 | scalar 1,024 | 108.8 | 71.7 | 1.517× |
| float64 | scalar 3 | 108.3 | 71.2 | 1.521× |
| iterable | 3 elements | 100.6 | 60.8 | 1.656× |
| iterable | 1,024 elements | 103.8 | 62.2 | 1.667× |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 362.9 | 206.7 | 1.755× |
| frombuffer.writable | 3 elements | 167.8 | 94.3 | 1.778× |
| Arguments: empty like shape | 512 × 3, float64 | 340.1 | 189.0 | 1.800× |
| frombuffer.writable | 1,024 elements | 168.4 | 91.0 | 1.851× |
| Arguments: empty like shape | 8 × 3, float64 | 254.8 | 135.3 | 1.882× |
| Array protocol: unpickle | 1,024 int64 elements | 2,410.6 | 1,272.0 | 1.895× |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 272.9 | 138.9 | 1.964× |
| Array method: tolistoftuples | 3 × 3 float64 | 328.3 | 166.4 | 1.973× |

## Assembly and shape

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 146.9 | 128.9 | 1.140× |
| Array method: transpose | 1,024 elements | 173.4 | 148.2 | 1.170× |
| Array method: transpose | 3 elements | 186.9 | 151.4 | 1.235× |
| Array method: ravel | 1,024 elements | 100.9 | 80.7 | 1.250× |
| Array method: ravel | 3 elements | 101.8 | 79.2 | 1.286× |
| Array method: reshape | 3 elements | 158.3 | 110.6 | 1.431× |
| Array method: flatten | 3 elements | 154.4 | 91.8 | 1.682× |
| variable-count repeat | 8 elements, float64, contiguous | 1,199.5 | 699.8 | 1.714× |
| Array method: flatten | 1,024 elements | 301.6 | 172.1 | 1.753× |
| concatenate | 1,024 elements | 636.7 | 343.2 | 1.855× |
| variable-count repeat | 8 elements, int64, contiguous | 1,299.2 | 699.5 | 1.857× |
| concatenate | 3 elements | 374.4 | 199.3 | 1.878× |
| Arguments: method reshape copy | 512 × 3, float64 | 582.1 | 307.5 | 1.893× |
| squeeze | 1 × 16 × 64 | 214.2 | 112.8 | 1.899× |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,380.1 | 708.9 | 1.947× |
| Arguments: transpose axes | 512 × 3, float64 | 393.1 | 201.6 | 1.950× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 747.4 | 374.9 | 1.994× |
| variable-count repeat | 8 elements, int64, reversed | 1,399.0 | 700.0 | 1.999× |
| variable-count repeat | 8 elements, float64, reversed | 1,399.2 | 700.0 | 1.999× |

## Broadcast elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,480.6 | 4,594.5 | 1.628× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,615.3 | 4,507.3 | 1.690× |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,532.9 | 4,431.4 | 1.700× |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,729.0 | 4,474.1 | 1.727× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 7,863.1 | 4,500.1 | 1.747× |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 7,844.9 | 4,444.2 | 1.765× |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 7,765.1 | 4,308.5 | 1.802× |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,548.6 | 4,180.9 | 1.805× |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,957.5 | 4,142.6 | 1.921× |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,887.5 | 4,083.7 | 1.931× |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,720.8 | 875.5 | 1.966× |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,713.5 | 866.4 | 1.978× |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,710.7 | 856.4 | 1.998× |

## Reductions and linear algebra

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 2,566.7 | 0.857× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,001.5 | 1,601.0 | 1.875× |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,001.6 | 1,601.0 | 1.875× |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,002.0 | 1,601.0 | 1.875× |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,002.2 | 1,601.0 | 1.875× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,702.0 | 1,401.0 | 1.929× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,752.0 | 1,401.0 | 1.964× |
| vector norm: ord=-2, axis=0 | 512 elements | 5,013.4 | 2,548.6 | 1.967× |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,801.4 | 1,401.0 | 2.000× |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,802.0 | 1,401.2 | 2.000× |

## Reversed-row elementwise

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 820.4 | 459.6 | 1.785× |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,364.1 | 735.9 | 1.854× |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,361.0 | 727.5 | 1.871× |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 827.9 | 441.2 | 1.876× |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,365.6 | 713.5 | 1.914× |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 581.0 | 303.6 | 1.914× |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 600.5 | 307.8 | 1.951× |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 595.4 | 304.0 | 1.959× |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 562.5 | 287.1 | 1.960× |

## Creation and copy

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Arguments: array copy | 512 × 3, float64 | 151.2 | 141.1 | 1.071× |
| Arguments: array copy | 8 × 3, float64 | 96.2 | 86.3 | 1.115× |
| zeros | 1,024 elements | 189.9 | 134.8 | 1.409× |
| zeros | 3 elements | 115.5 | 76.3 | 1.513× |
| Array method: copy | 3 elements | 153.3 | 89.0 | 1.722× |
| Array method: copy | 1,024 elements | 295.9 | 170.4 | 1.737× |
| empty like | 3 elements | 192.2 | 98.5 | 1.952× |

## Predicates and comparisons

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| integer operator.not equal | 1,024 elements, int64 | 407.3 | 294.4 | 1.383× |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,132.2 | 1,764.3 | 1.775× |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,096.5 | 1,664.4 | 1.860× |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,345.1 | 1,776.0 | 1.884× |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,103.3 | 1,597.9 | 1.942× |
| less | 1,024 elements | 378.8 | 194.4 | 1.948× |
| integer equal | 1,024 elements, int64 | 359.2 | 179.7 | 1.999× |

## Reusable output

| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |
| --- | --- | ---: | ---: | ---: |
| Output reuse: sqrt | 512 × 3, float64 | 640.5 | 468.3 | 1.368× |
| Output reuse: trunc | 512 × 3, float64 | 348.1 | 175.4 | 1.985× |
| Output reuse: divmod | 8 × 3, float64 | 610.1 | 306.0 | 1.994× |
