# Benchmark target status

1687/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| vector norm: ord=-1, axis=0 | 512 elements | 0.003× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 0.006× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 0.006× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 0.026× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 0.027× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 512 elements | 0.029× | ≥1.2× faster |
| 2D vector cross product | pre-existing rows | 0.034× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 0.035× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 0.037× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 0.037× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 0.038× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.049× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.052× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.053× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.053× | ≥1.2× faster |
| vector norm: ord=0, axis=0 | 512 elements | 0.064× | ≥1.2× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 0.109× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.119× | ≥1.2× faster |
| isnan | 1,024 elements | 0.119× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 8 elements | 0.124× | ≥1.2× faster |
| isinf | 1,024 elements | 0.126× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 0.132× | ≥1.2× faster |
| minimum | 1,024 elements | 0.133× | ≥1.2× faster |
| maximum | 1,024 elements | 0.138× | ≥1.2× faster |
| signbit | 1,024 elements | 0.165× | ≥1.2× faster |
| divide | 1,024 elements | 0.176× | ≥1.2× faster |
| true divide | 1,024 elements | 0.178× | ≥1.2× faster |
| Output reuse: isneginf | 512 × 3, float64 | 0.182× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.197× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 0.201× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 0.205× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.214× | ≥1.2× faster |
| Output reuse: isposinf | 512 × 3, float64 | 0.226× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 0.258× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 0.259× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 0.268× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 0.273× | ≥1.2× faster |
| Output reuse: vecdot | 8 × 3, float64 | 0.280× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.282× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 0.282× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 0.299× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 0.304× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 0.313× | ≥1.2× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 0.330× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.333× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.333× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.335× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.340× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.352× | ≥1.2× faster |
| isneginf | 1,024 elements | 0.358× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.376× | ≥1.2× faster |
| trunc | 1,024 elements | 0.379× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.393× | ≥1.2× faster |
| ceil | 1,024 elements | 0.413× | ≥1.2× faster |
| normalize | 1,024 elements | 0.419× | ≥1.2× faster |
| floor | 1,024 elements | 0.420× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.421× | ≥1.2× faster |
| rint | 1,024 elements | 0.432× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.442× | ≥1.2× faster |
| cross | 3 elements | 0.443× | ≥1.2× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 0.448× | ≥1.2× faster |
| isposinf | 1,024 elements | 0.455× | ≥1.2× faster |
| power | 1,024 elements | 0.465× | ≥1.2× faster |
| 3D vector cross product | pre-existing rows | 0.469× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 0.473× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.480× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.481× | ≥1.2× faster |
| pow | 1,024 elements | 0.481× | ≥1.2× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 0.483× | ≥1.2× faster |
| 3D vector length (norm) | pre-existing rows | 0.495× | ≥1.2× faster |
| fmin | 1,024 elements | 0.504× | ≥1.2× faster |
| 2D vector length (norm) | pre-existing rows | 0.507× | ≥1.2× faster |
| linalg.norm | 3 elements | 0.510× | ≥1.2× faster |
| divide | 3 elements | 0.538× | ≥1.2× faster |
| true divide | 3 elements | 0.543× | ≥1.2× faster |
| fmax | 1,024 elements | 0.544× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.561× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.583× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.586× | ≥1.2× faster |
| subtract | 3 elements | 0.591× | ≥1.2× faster |
| pow | 3 elements | 0.596× | ≥1.2× faster |
| add | 3 elements | 0.597× | ≥1.2× faster |
| power | 3 elements | 0.597× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.601× | ≥1.2× faster |
| multiply | 3 elements | 0.605× | ≥1.2× faster |
| 3D vector component-wise division | pre-existing rows | 0.609× | ≥1.2× faster |
| cross | 1,024 × 3 | 0.613× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.621× | ≥1.2× faster |
| mod | 3 elements | 0.622× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.623× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.624× | ≥1.2× faster |
| 2D vector component-wise division | pre-existing rows | 0.625× | ≥1.2× faster |
| remainder | 3 elements | 0.629× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.632× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.633× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.637× | ≥1.2× faster |
| 2D vector addition | pre-existing rows | 0.640× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.645× | ≥1.2× faster |
| 3D vector addition | pre-existing rows | 0.651× | ≥1.2× faster |
| 3D vector subtraction | pre-existing rows | 0.667× | ≥1.2× faster |
| 2D vector subtraction | pre-existing rows | 0.673× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.673× | ≥1.2× faster |
| 3D vector component-wise multiplication | pre-existing rows | 0.674× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.675× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.675× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.682× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.688× | ≥1.2× faster |
| arctan | 1,024 elements | 0.694× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.697× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 0.708× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.711× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.711× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.715× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.721× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.725× | ≥1.2× faster |
| 2D vector normalization | pre-existing rows | 0.729× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 0.737× | ≥1.2× faster |
| 2D vector component-wise multiplication | pre-existing rows | 0.738× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 0.739× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.739× | ≥1.2× faster |
| Output reuse: logical xor | 8 × 3, float64 | 0.739× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.742× | ≥1.2× faster |
| Output reuse: logical or | 8 × 3, float64 | 0.745× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.747× | ≥1.2× faster |
| maximum | 3 elements | 0.747× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.750× | ≥1.2× faster |
| Output reuse: logical and | 8 × 3, float64 | 0.757× | ≥1.2× faster |
| Output reuse: logical or | 512 × 3, float64 | 0.759× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 0.761× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.767× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 0.770× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.775× | ≥1.2× faster |
| minimum | 3 elements | 0.781× | ≥1.2× faster |
| arccos | 1,024 elements | 0.782× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.785× | ≥1.2× faster |
| normalize | 3 elements | 0.787× | ≥1.2× faster |
| 3D vector normalization | pre-existing rows | 0.795× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.798× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.800× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.805× | ≥1.2× faster |
| vecdot | 3 elements | 0.806× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.807× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.808× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 0.809× | ≥1.2× faster |
| subtract | 1,024 elements | 0.815× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.817× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.818× | ≥1.2× faster |
| log | 1,024 elements | 0.820× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.823× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.827× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.827× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.827× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.829× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.830× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.831× | ≥1.2× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 0.839× | ≥1.2× faster |
| add | 1,024 elements | 0.843× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.843× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.845× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.848× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 8 elements | 0.848× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.850× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.860× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.862× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.863× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.868× | ≥1.2× faster |
| log2 | 1,024 elements | 0.869× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.876× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 8 elements | 0.879× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.880× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.885× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.888× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.888× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.889× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.891× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.893× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.901× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.903× | ≥1.2× faster |
| Output reuse: isinf | 8 × 3, float64 | 0.904× | ≥1.2× faster |
| right shift | 1,024 elements | 0.911× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 0.912× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.917× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 0.917× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.919× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.919× | ≥1.2× faster |
| log1p | 1,024 elements | 0.923× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.923× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.923× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.923× | ≥1.2× faster |
| argmin | 1,024 elements | 0.924× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.926× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.936× | ≥1.2× faster |
| multiply | 1,024 elements | 0.936× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 0.938× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.940× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 0.941× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 0.941× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 0.941× | ≥1.2× faster |
| argmax | 1,024 elements | 0.943× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.949× | ≥1.2× faster |
| sign | 1,024 elements | 0.950× | ≥1.2× faster |
| sqrt out | 512 elements | 0.951× | ≥1.2× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 0.954× | ≥1.2× faster |
| Output reuse: isnan | 8 × 3, float64 | 0.956× | ≥1.2× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 0.960× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.960× | ≥1.2× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 0.969× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.973× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.977× | ≥1.2× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 0.979× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.987× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.992× | ≥1.2× faster |
| asarray | 1,024 elements | 0.992× | ≥1.2× faster |
| 2D vector addition | existing row, tuple as right operand | 0.998× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.999× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.000× | ≥1.2× faster |
| logical xor | 1,024 elements | 1.001× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.001× | ≥1.2× faster |
| 2D vector subtraction | existing row, tuple as right operand | 1.012× | ≥1.2× faster |
| bincount | 1,024 elements | 1.028× | ≥1.2× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 1.031× | ≥1.2× faster |
| Output reuse: isfinite | 8 × 3, float64 | 1.035× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.036× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.039× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.045× | ≥1.2× faster |
| 2D vector addition | existing row, tuple as left operand | 1.048× | ≥1.2× faster |
| 3D vector subtraction | existing row, tuple as right operand | 1.051× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.055× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.059× | ≥1.2× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 1.060× | ≥1.2× faster |
| exp | 1,024 elements | 1.061× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.062× | ≥1.2× faster |
| left shift | 1,024 elements | 1.064× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.066× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.068× | ≥1.2× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1.068× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.072× | ≥1.2× faster |
| Output reuse: signbit | 8 × 3, float64 | 1.075× | ≥1.2× faster |
| logical not | 1,024 elements | 1.077× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 3D vector addition | existing row, tuple as right operand | 1.077× | ≥1.2× faster |
| determinant | 32 × 32 | 1.079× | ≥1.2× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1.079× | ≥1.2× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1.080× | ≥1.2× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1.082× | ≥1.2× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1.083× | ≥1.2× faster |
| linalg.det | 32 × 32 | 1.088× | ≥1.2× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1.089× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.096× | ≥1.2× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 1.097× | ≥1.2× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1.099× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.100× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.104× | ≥1.2× faster |
| less | 1,024 elements | 1.104× | ≥1.2× faster |
| 3D vector addition | existing row, tuple as left operand | 1.107× | ≥1.2× faster |
| divmod | 1,024 elements | 1.107× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.110× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.111× | ≥1.2× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1.117× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.121× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.125× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.128× | ≥1.2× faster |
| less equal | 1,024 elements | 1.130× | ≥1.2× faster |
| remainder | 1,024 elements | 1.130× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.131× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.132× | ≥1.2× faster |
| greater | 1,024 elements | 1.132× | ≥1.2× faster |
| 2D vector addition | indexed row, tuple as right operand | 1.133× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.135× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.140× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.144× | ≥1.2× faster |
| rad2deg | 3 elements | 1.148× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 1.148× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.150× | ≥1.2× faster |
| equal | 1,024 elements | 1.152× | ≥1.2× faster |
| 3D vector addition | indexed row, tuple as right operand | 1.154× | ≥1.2× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.155× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.158× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.159× | ≥1.2× faster |
| not equal | 1,024 elements | 1.162× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.167× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.169× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.171× | ≥1.2× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1.172× | ≥1.2× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1.172× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1.173× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.176× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.176× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.176× | ≥1.2× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1.178× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.179× | ≥1.2× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1.180× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.182× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.182× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.185× | ≥1.2× faster |
| 3D vector addition | indexed row, tuple as left operand | 1.187× | ≥1.2× faster |
| mod | 1,024 elements | 1.191× | ≥1.2× faster |
| 2D vector addition | indexed row, tuple as left operand | 1.192× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.194× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.995× | parity |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.195× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.195× | ≥1.2× faster |
| interp | 1,024 elements | 1.198× | ≥1.2× faster |
