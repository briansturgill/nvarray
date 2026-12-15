# Benchmark target status

1698/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| vector norm: ord=-1, axis=0 | 512 elements | 0.002× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 0.006× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 0.006× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 0.025× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 0.030× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 512 elements | 0.030× | ≥1.2× faster |
| 2D vector cross product | pre-existing rows | 0.032× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 0.033× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 0.036× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 0.037× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 0.037× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.055× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.055× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.058× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.060× | ≥1.2× faster |
| vector norm: ord=0, axis=0 | 512 elements | 0.062× | ≥1.2× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 0.106× | ≥1.2× faster |
| isnan | 1,024 elements | 0.111× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 8 elements | 0.118× | ≥1.2× faster |
| isinf | 1,024 elements | 0.118× | ≥1.2× faster |
| signbit | 1,024 elements | 0.119× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.125× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 0.132× | ≥1.2× faster |
| minimum | 1,024 elements | 0.144× | ≥1.2× faster |
| maximum | 1,024 elements | 0.145× | ≥1.2× faster |
| Output reuse: isneginf | 512 × 3, float64 | 0.171× | ≥1.2× faster |
| true divide | 1,024 elements | 0.190× | ≥1.2× faster |
| divide | 1,024 elements | 0.191× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 0.194× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.197× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.203× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 0.204× | ≥1.2× faster |
| Output reuse: isposinf | 512 × 3, float64 | 0.222× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 0.266× | ≥1.2× faster |
| Output reuse: vecdot | 8 × 3, float64 | 0.271× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 0.277× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 0.291× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 0.298× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.299× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 0.303× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.309× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 0.309× | ≥1.2× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 0.313× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.329× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 0.336× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 0.341× | ≥1.2× faster |
| rint | 1,024 elements | 0.353× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.355× | ≥1.2× faster |
| isneginf | 1,024 elements | 0.358× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.364× | ≥1.2× faster |
| floor | 1,024 elements | 0.392× | ≥1.2× faster |
| trunc | 1,024 elements | 0.392× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.404× | ≥1.2× faster |
| 3D vector cross product | pre-existing rows | 0.418× | ≥1.2× faster |
| cross | 3 elements | 0.431× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.432× | ≥1.2× faster |
| ceil | 1,024 elements | 0.441× | ≥1.2× faster |
| normalize | 1,024 elements | 0.445× | ≥1.2× faster |
| isposinf | 1,024 elements | 0.446× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.451× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.451× | ≥1.2× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 0.451× | ≥1.2× faster |
| pow | 1,024 elements | 0.457× | ≥1.2× faster |
| power | 1,024 elements | 0.459× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.460× | ≥1.2× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 0.463× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.465× | ≥1.2× faster |
| fmin | 1,024 elements | 0.467× | ≥1.2× faster |
| 3D vector length (norm) | pre-existing rows | 0.472× | ≥1.2× faster |
| fmax | 1,024 elements | 0.478× | ≥1.2× faster |
| 2D vector length (norm) | pre-existing rows | 0.487× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 0.488× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.509× | ≥1.2× faster |
| linalg.norm | 3 elements | 0.530× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.531× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.534× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.558× | ≥1.2× faster |
| divide | 3 elements | 0.562× | ≥1.2× faster |
| true divide | 3 elements | 0.567× | ≥1.2× faster |
| pow | 3 elements | 0.595× | ≥1.2× faster |
| power | 3 elements | 0.602× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.604× | ≥1.2× faster |
| 2D vector component-wise division | pre-existing rows | 0.607× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.607× | ≥1.2× faster |
| 3D vector component-wise division | pre-existing rows | 0.611× | ≥1.2× faster |
| 2D vector component-wise multiplication | pre-existing rows | 0.613× | ≥1.2× faster |
| add | 3 elements | 0.625× | ≥1.2× faster |
| 2D vector addition | pre-existing rows | 0.629× | ≥1.2× faster |
| subtract | 3 elements | 0.631× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.633× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.643× | ≥1.2× faster |
| 3D vector component-wise multiplication | pre-existing rows | 0.648× | ≥1.2× faster |
| multiply | 3 elements | 0.650× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.651× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.656× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.657× | ≥1.2× faster |
| remainder | 3 elements | 0.662× | ≥1.2× faster |
| 3D vector normalization | pre-existing rows | 0.664× | ≥1.2× faster |
| cross | 1,024 × 3 | 0.667× | ≥1.2× faster |
| mod | 3 elements | 0.668× | ≥1.2× faster |
| 3D vector subtraction | pre-existing rows | 0.668× | ≥1.2× faster |
| 2D vector subtraction | pre-existing rows | 0.669× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.672× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.673× | ≥1.2× faster |
| 3D vector addition | pre-existing rows | 0.680× | ≥1.2× faster |
| 2D vector normalization | pre-existing rows | 0.680× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.681× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.690× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.691× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.693× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.702× | ≥1.2× faster |
| normalize | 3 elements | 0.704× | ≥1.2× faster |
| arctan | 1,024 elements | 0.719× | ≥1.2× faster |
| Output reuse: logical xor | 8 × 3, float64 | 0.723× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.723× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.725× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.727× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 0.735× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.736× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.736× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.738× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 0.739× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.741× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.742× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.746× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 0.751× | ≥1.2× faster |
| maximum | 3 elements | 0.756× | ≥1.2× faster |
| Output reuse: logical and | 8 × 3, float64 | 0.767× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.767× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 0.769× | ≥1.2× faster |
| Output reuse: logical or | 8 × 3, float64 | 0.774× | ≥1.2× faster |
| vecdot | 3 elements | 0.774× | ≥1.2× faster |
| Output reuse: logical or | 512 × 3, float64 | 0.775× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.784× | ≥1.2× faster |
| arccos | 1,024 elements | 0.785× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.788× | ≥1.2× faster |
| minimum | 3 elements | 0.789× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 0.790× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.800× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.801× | ≥1.2× faster |
| multiply | 1,024 elements | 0.809× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.810× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.811× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.811× | ≥1.2× faster |
| add | 1,024 elements | 0.818× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.821× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 8 elements | 0.822× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.825× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.825× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.827× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.827× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.829× | ≥1.2× faster |
| log | 1,024 elements | 0.839× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.842× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.845× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.853× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 0.854× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.854× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.857× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.859× | ≥1.2× faster |
| log1p | 1,024 elements | 0.864× | ≥1.2× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 0.866× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.872× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.874× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.875× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.882× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 0.882× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.885× | ≥1.2× faster |
| right shift | 1,024 elements | 0.886× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.887× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.890× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.892× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.893× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.894× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.895× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.899× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.901× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.902× | ≥1.2× faster |
| log2 | 1,024 elements | 0.903× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.904× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.907× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.910× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 8 elements | 0.910× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.912× | ≥1.2× faster |
| subtract | 1,024 elements | 0.917× | ≥1.2× faster |
| sign | 1,024 elements | 0.919× | ≥1.2× faster |
| around | 1,024 elements | 0.923× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.923× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.927× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.929× | ≥1.2× faster |
| argmax | 1,024 elements | 0.932× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.935× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 0.941× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.950× | ≥1.2× faster |
| sqrt out | 512 elements | 0.953× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.958× | ≥1.2× faster |
| argmin | 1,024 elements | 0.958× | ≥1.2× faster |
| asarray | 1,024 elements | 0.966× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.968× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.969× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.978× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.984× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.994× | ≥1.2× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 0.996× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 1.013× | ≥1.2× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1.014× | ≥1.2× faster |
| bincount | 1,024 elements | 1.015× | ≥1.2× faster |
| round | 1,024 elements | 1.015× | ≥1.2× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 1.016× | ≥1.2× faster |
| 2D vector addition | existing row, tuple as left operand | 1.018× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.022× | ≥1.2× faster |
| Output reuse: isinf | 8 × 3, float64 | 1.023× | ≥1.2× faster |
| Output reuse: signbit | 8 × 3, float64 | 1.024× | ≥1.2× faster |
| left shift | 1,024 elements | 1.030× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.031× | ≥1.2× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 1.036× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.036× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.038× | ≥1.2× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1.042× | ≥1.2× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1.044× | ≥1.2× faster |
| rad2deg | 3 elements | 1.046× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.047× | ≥1.2× faster |
| Output reuse: isfinite | 8 × 3, float64 | 1.047× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.049× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| 3D vector addition | existing row, tuple as left operand | 1.056× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.058× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.061× | ≥1.2× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1.065× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1.067× | ≥1.2× faster |
| Output reuse: isnan | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| divmod | 1,024 elements | 1.072× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.075× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.078× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.078× | ≥1.2× faster |
| 2D vector subtraction | existing row, tuple as right operand | 1.080× | ≥1.2× faster |
| determinant | 32 × 32 | 1.084× | ≥1.2× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 1.086× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.086× | ≥1.2× faster |
| 2D vector addition | existing row, tuple as right operand | 1.089× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.091× | ≥1.2× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1.096× | ≥1.2× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 1.096× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.098× | ≥1.2× faster |
| degrees | 3 elements | 1.098× | ≥1.2× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1.102× | ≥1.2× faster |
| exp | 1,024 elements | 1.106× | ≥1.2× faster |
| log2 | 3 elements | 1.108× | ≥1.2× faster |
| less | 1,024 elements | 1.111× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.114× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.116× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| 3D vector subtraction | existing row, tuple as right operand | 1.118× | ≥1.2× faster |
| logical not | 1,024 elements | 1.124× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| log1p | 3 elements | 1.125× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.128× | ≥1.2× faster |
| 3D vector addition | existing row, tuple as right operand | 1.130× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.131× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.135× | ≥1.2× faster |
| not equal | 1,024 elements | 1.139× | ≥1.2× faster |
| exp | 3 elements | 1.141× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.146× | ≥1.2× faster |
| mod | 1,024 elements | 1.148× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.151× | ≥1.2× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1.152× | ≥1.2× faster |
| greater | 1,024 elements | 1.153× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1.154× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.159× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.160× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.161× | ≥1.2× faster |
| linalg.det | 32 × 32 | 1.162× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| log | 3 elements | 1.170× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.977× | parity |
| argsort | 1,024 elements, non-monotonic, repeated | 1.173× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1.175× | ≥1.2× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1.179× | ≥1.2× faster |
| equal | 1,024 elements | 1.180× | ≥1.2× faster |
| integer multiply | 1,024 elements, int64 | 1.181× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.182× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.184× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.185× | ≥1.2× faster |
| 2D vector addition | indexed row, tuple as left operand | 1.188× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.195× | ≥1.2× faster |
| remainder | 1,024 elements | 1.195× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.996× | parity |
| 3D vector component-wise division | indexed row, tuple as right operand | 1.198× | ≥1.2× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1.198× | ≥1.2× faster |
