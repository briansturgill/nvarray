# Benchmark target status

1821/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.351× | ≥1.2× faster |
| trunc | 1,024 elements | 0.354× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.365× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.377× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.389× | ≥1.2× faster |
| ceil | 1,024 elements | 0.399× | ≥1.2× faster |
| rint | 1,024 elements | 0.415× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.417× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.423× | ≥1.2× faster |
| floor | 1,024 elements | 0.453× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.492× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.502× | ≥1.2× faster |
| fmax | 1,024 elements | 0.514× | ≥1.2× faster |
| minimum | 1,024 elements | 0.544× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.551× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.561× | ≥1.2× faster |
| fmin | 1,024 elements | 0.563× | ≥1.2× faster |
| maximum | 1,024 elements | 0.565× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.571× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.603× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.656× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.671× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.674× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.693× | ≥1.2× faster |
| isnan | 1,024 elements | 0.720× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.726× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.729× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.730× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.752× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.753× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.792× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.802× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.810× | ≥1.2× faster |
| argmin | 1,024 elements | 0.812× | ≥1.2× faster |
| pow | 1,024 elements | 0.816× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.819× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.825× | ≥1.2× faster |
| power | 1,024 elements | 0.826× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.830× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.832× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.840× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.841× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.848× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.848× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.850× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.852× | ≥1.2× faster |
| right shift | 1,024 elements | 0.853× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.858× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.859× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.866× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.870× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.870× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.871× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.871× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.872× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.872× | ≥1.2× faster |
| argmax | 1,024 elements | 0.873× | ≥1.2× faster |
| arctan | 1,024 elements | 0.874× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.875× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.875× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.876× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.877× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.880× | ≥1.2× faster |
| log | 1,024 elements | 0.882× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.885× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.885× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.888× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.888× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.891× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.896× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.908× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.910× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.911× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.915× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.923× | ≥1.2× faster |
| log1p | 1,024 elements | 0.923× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.924× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.929× | ≥1.2× faster |
| log2 | 1,024 elements | 0.936× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.936× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.942× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.946× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.954× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.955× | ≥1.2× faster |
| asarray | 1,024 elements | 0.957× | ≥1.2× faster |
| sqrt out | 512 elements | 0.957× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.967× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.968× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.981× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.981× | ≥1.2× faster |
| logical and | 1,024 elements | 0.988× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.991× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.992× | ≥1.2× faster |
| true divide | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.993× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.993× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.997× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| divide | 1,024 elements | 1.002× | ≥1.2× faster |
| Array method: max | 1,024 elements | 1.007× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.008× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.019× | ≥1.2× faster |
| Array method: min | 1,024 elements | 1.021× | ≥1.2× faster |
| left shift | 1,024 elements | 1.022× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.031× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.035× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.037× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.045× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.050× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.053× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.054× | ≥1.2× faster |
| sign | 1,024 elements | 1.057× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.058× | ≥1.2× faster |
| exp | 1,024 elements | 1.058× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.059× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.059× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.065× | ≥1.2× faster |
| floor divide | 3 elements | 1.073× | ≥1.2× faster |
| power | 3 elements | 1.088× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.097× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.098× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| isinf | 1,024 elements | 1.102× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.105× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.109× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.110× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| greater | 1,024 elements | 1.113× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.117× | ≥1.2× faster |
| less equal | 1,024 elements | 1.117× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.119× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.122× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| pow | 3 elements | 1.127× | ≥1.2× faster |
| logical not | 1,024 elements | 1.127× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.127× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.127× | ≥1.2× faster |
| equal | 1,024 elements | 1.128× | ≥1.2× faster |
| mod | 3 elements | 1.129× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.130× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.130× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.130× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.131× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.135× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.139× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.139× | ≥1.2× faster |
| mod | 1,024 elements | 1.141× | ≥1.2× faster |
| remainder | 3 elements | 1.143× | ≥1.2× faster |
| less | 1,024 elements | 1.150× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.152× | ≥1.2× faster |
| bincount | 1,024 elements | 1.155× | ≥1.2× faster |
| interp | 1,024 elements | 1.156× | ≥1.2× faster |
| around | 1,024 elements | 1.162× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 1.163× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.167× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.170× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.172× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.173× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.175× | ≥1.2× faster |
| remainder | 1,024 elements | 1.175× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.176× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.177× | ≥1.2× faster |
| not equal | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.184× | ≥1.2× faster |
| round | 1,024 elements | 1.187× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.187× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.191× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.195× | ≥1.2× faster |
