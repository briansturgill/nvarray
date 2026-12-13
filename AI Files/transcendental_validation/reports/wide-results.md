# Wide-range transcendental timings

NumPy 2.5.5 and nvarray reused an output for 262,144 float64 values.
Each reported time is the median from three runs for that backend.
Times are in milliseconds. Ratios divide NumPy time by nvarray time.

| Operation | Linux native NumPy / nvarray | Linux common NumPy / nvarray | Windows native NumPy / nvarray | Windows common NumPy / nvarray |
| --- | ---: | ---: | ---: | ---: |
| `arcsin` | 1.000 / 0.670 (1.49×) | 1.005 / 0.648 (1.55×) | 0.947 / 0.628 (1.51×) | 1.002 / 0.630 (1.59×) |
| `arccos` | 1.067 / 0.529 (2.02×) | 1.066 / 0.548 (1.94×) | 0.872 / 0.556 (1.57×) | 0.871 / 0.528 (1.65×) |
| `arctan` | 0.855 / 0.989 (0.86×) | 0.858 / 0.989 (0.87×) | 0.738 / 0.932 (0.79×) | 0.735 / 0.935 (0.79×) |
| `arctan2` | 1.917 / 1.195 (1.60×) | 1.927 / 1.197 (1.61×) | 1.978 / 1.069 (1.85×) | 1.981 / 1.067 (1.86×) |
| `sinh` | 1.283 / 1.609 (0.80×) | 1.286 / 1.581 (0.81×) | 1.286 / 1.644 (0.78×) | 1.292 / 1.602 (0.81×) |
| `arcsinh` | 1.141 / 1.791 (0.64×) | 1.137 / 1.815 (0.63×) | 1.722 / 2.054 (0.84×) | 1.718 / 2.042 (0.84×) |
| `exp` | 0.807 / 0.637 (1.27×) | 0.794 / 0.621 (1.28×) | 0.586 / 0.464 (1.26×) | 0.585 / 0.465 (1.26×) |
| `expm1` | 0.996 / 0.965 (1.03×) | 0.991 / 0.973 (1.02×) | 0.869 / 1.060 (0.82×) | 0.904 / 1.026 (0.88×) |
| `log` | 0.900 / 1.227 (0.73×) | 0.857 / 1.165 (0.74×) | 0.728 / 1.137 (0.64×) | 0.730 / 1.133 (0.64×) |
| `log2` | 0.857 / 1.223 (0.70×) | 0.899 / 1.284 (0.70×) | 0.723 / 1.362 (0.53×) | 0.725 / 1.211 (0.60×) |
| `log10` | 1.276 / 1.412 (0.90×) | 1.292 / 1.406 (0.92×) | 1.143 / 1.346 (0.85×) | 1.137 / 1.333 (0.85×) |
| `log1p` | 1.198 / 1.096 (1.09×) | 1.208 / 1.094 (1.10×) | 1.150 / 1.062 (1.08×) | 1.150 / 1.068 (1.08×) |
| `power` | 1.667 / 1.352 (1.23×) | 1.668 / 1.352 (1.23×) | 1.716 / 1.269 (1.35×) | 1.658 / 1.260 (1.32×) |

The `exp` inputs are evenly spaced from −600 to 600. The `power`
bases are logarithmically spaced from exp(−30) to exp(30), with
exponents from 0.04 to 2. The full benchmark reports use the
repository fixtures.
