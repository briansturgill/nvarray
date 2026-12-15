# Benchmark target status

1794/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| vector norm: ord=-1, axis=0 | 512 elements | 0.002× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 0.007× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 0.007× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 0.024× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 0.026× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 512 elements | 0.027× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 0.029× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 0.036× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 0.036× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 0.037× | ≥1.2× faster |
| 2D vector cross product | pre-existing rows | 0.041× | ≥1.2× faster |
| vector norm: ord=0, axis=0 | 512 elements | 0.066× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.087× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.091× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.100× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.104× | ≥1.2× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 0.110× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 8 elements | 0.125× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 0.129× | ≥1.2× faster |
| signbit | 1,024 elements | 0.142× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.149× | ≥1.2× faster |
| isinf | 1,024 elements | 0.160× | ≥1.2× faster |
| isnan | 1,024 elements | 0.162× | ≥1.2× faster |
| true divide | 1,024 elements | 0.165× | ≥1.2× faster |
| divide | 1,024 elements | 0.165× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 0.194× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 0.196× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 0.208× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 0.212× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.214× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 0.220× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.232× | ≥1.2× faster |
| minimum | 1,024 elements | 0.238× | ≥1.2× faster |
| maximum | 1,024 elements | 0.240× | ≥1.2× faster |
| argmax | 1,024 elements | 0.252× | ≥1.2× faster |
| argmin | 1,024 elements | 0.255× | ≥1.2× faster |
| Output reuse: isneginf | 512 × 3, float64 | 0.264× | ≥1.2× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 0.276× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 0.304× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 0.306× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 0.308× | ≥1.2× faster |
| Output reuse: vecdot | 8 × 3, float64 | 0.331× | ≥1.2× faster |
| Output reuse: isposinf | 512 × 3, float64 | 0.338× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 0.339× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.348× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 0.360× | ≥1.2× faster |
| fmin | 1,024 elements | 0.360× | ≥1.2× faster |
| fmax | 1,024 elements | 0.362× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 0.364× | ≥1.2× faster |
| normalize | 1,024 elements | 0.375× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.396× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.399× | ≥1.2× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 0.408× | ≥1.2× faster |
| cross | 3 elements | 0.412× | ≥1.2× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 0.413× | ≥1.2× faster |
| 3D vector cross product | pre-existing rows | 0.413× | ≥1.2× faster |
| isneginf | 1,024 elements | 0.423× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.427× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.429× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.434× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 0.438× | ≥1.2× faster |
| amin | 1,024 elements | 0.453× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.460× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.471× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.476× | ≥1.2× faster |
| ptp | 1,024 elements | 0.489× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.512× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.513× | ≥1.2× faster |
| 2D vector length (norm) | pre-existing rows | 0.542× | ≥1.2× faster |
| isposinf | 1,024 elements | 0.542× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 0.543× | ≥1.2× faster |
| 3D vector length (norm) | pre-existing rows | 0.543× | ≥1.2× faster |
| linalg.norm | 3 elements | 0.545× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.559× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.569× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.570× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.574× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.575× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.580× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.581× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.598× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.602× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.603× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.609× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.614× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.623× | ≥1.2× faster |
| cross | 1,024 × 3 | 0.632× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.641× | ≥1.2× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 0.688× | ≥1.2× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.697× | ≥1.2× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 0.698× | ≥1.2× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 0.698× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.703× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.713× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.723× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.734× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.735× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.737× | ≥1.2× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 0.740× | ≥1.2× faster |
| unique with inverse indices | 512 elements, float64, reversed | 0.755× | ≥1.2× faster |
| divide | 3 elements | 0.757× | ≥1.2× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 0.758× | ≥1.2× faster |
| true divide | 3 elements | 0.762× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.769× | ≥1.2× faster |
| normalize | 3 elements | 0.777× | ≥1.2× faster |
| Output reuse: logical xor | 8 × 3, float64 | 0.782× | ≥1.2× faster |
| Output reuse: logical or | 8 × 3, float64 | 0.793× | ≥1.2× faster |
| Output reuse: logical and | 8 × 3, float64 | 0.794× | ≥1.2× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 0.798× | ≥1.2× faster |
| 2D vector normalization | pre-existing rows | 0.799× | ≥1.2× faster |
| 3D vector normalization | pre-existing rows | 0.803× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.805× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 8 elements | 0.808× | ≥1.2× faster |
| add | 3 elements | 0.809× | ≥1.2× faster |
| subtract | 3 elements | 0.811× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.812× | ≥1.2× faster |
| power | 1,024 elements | 0.814× | ≥1.2× faster |
| multiply | 3 elements | 0.814× | ≥1.2× faster |
| pow | 1,024 elements | 0.816× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.821× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 8 elements | 0.824× | ≥1.2× faster |
| 3D vector component-wise division | pre-existing rows | 0.829× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 0.833× | ≥1.2× faster |
| 2D vector component-wise division | pre-existing rows | 0.834× | ≥1.2× faster |
| linalg.det | 32 × 32 | 0.843× | ≥1.2× faster |
| determinant | 32 × 32 | 0.846× | ≥1.2× faster |
| amax | 1,024 elements | 0.854× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 0.864× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.867× | ≥1.2× faster |
| 3D vector subtraction | pre-existing rows | 0.867× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 0.868× | ≥1.2× faster |
| pow | 3 elements | 0.868× | ≥1.2× faster |
| power | 3 elements | 0.869× | ≥1.2× faster |
| 2D vector subtraction | pre-existing rows | 0.872× | ≥1.2× faster |
| 3D vector component-wise multiplication | pre-existing rows | 0.876× | ≥1.2× faster |
| 2D vector component-wise multiplication | pre-existing rows | 0.877× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.880× | ≥1.2× faster |
| 2D vector addition | pre-existing rows | 0.882× | ≥1.2× faster |
| 3D vector addition | pre-existing rows | 0.883× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.901× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.902× | ≥1.2× faster |
| remainder | 3 elements | 0.919× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.920× | ≥1.2× faster |
| mod | 3 elements | 0.921× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.928× | ≥1.2× faster |
| minimum | 3 elements | 0.928× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.931× | ≥1.2× faster |
| maximum | 3 elements | 0.932× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.943× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.943× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.947× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.958× | ≥1.2× faster |
| Output reuse: logical or | 512 × 3, float64 | 0.965× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.972× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.982× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.987× | ≥1.2× faster |
| asarray | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 0.999× | ≥1.2× faster |
| subtract | 1,024 elements | 1.003× | ≥1.2× faster |
| add | 1,024 elements | 1.008× | ≥1.2× faster |
| multiply | 1,024 elements | 1.011× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 1.019× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.029× | ≥1.2× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1.031× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.031× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.035× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.037× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.039× | ≥1.2× faster |
| logical not | 1,024 elements | 1.043× | ≥1.2× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1.053× | ≥1.2× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1.059× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1.063× | ≥1.2× faster |
| vecdot | 3 elements | 1.065× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.081× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.081× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.087× | ≥1.2× faster |
| divmod | 1,024 elements | 1.110× | ≥1.2× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.124× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.127× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.128× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.129× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.130× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.138× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.151× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1.155× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.155× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.166× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.169× | ≥1.2× faster |
| hypot | 1,024 elements | 1.170× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.175× | ≥1.2× faster |
| logical xor | 1,024 elements | 1.175× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.176× | ≥1.2× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 1.180× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.182× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.182× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.183× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 1.186× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.188× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.193× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.199× | ≥1.2× faster |
