# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, int64, reversed | 6,273.0 | 13,330.0 | 2.12× slower |
| integer minimum **NumPy wins** | 3 elements, int64 | 227.0 | 443.5 | 1.95× slower |
| less **NumPy wins** | 1,024 elements | 370.6 | 524.3 | 1.41× slower |
| integer subtract **NumPy wins** | 1,024 elements, int64 | 430.8 | 593.8 | 1.38× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 374.9 | 481.0 | 1.28× slower |
| asarray **NumPy wins** | 1,024 elements | 58.8 | 62.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.3 | 61.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 59.3 | 61.3 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.5 | 48.5 | 1.02× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 153.2 | 156.1 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 49.1 | 49.1 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 75,312.7 | 75,033.9 | 1.00× faster |
| Array method: tolist | 1,024 elements | 14,717.4 | 14,154.7 | 1.04× faster |
| Array method: tolist | 3 elements | 127.6 | 122.6 | 1.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 458.7 | 439.4 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 193.4 | 184.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,455.0 | 63,768.4 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 149.5 | 139.6 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 149.6 | 139.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.6 | 139.6 | 1.07× faster |
| Array method: tobytes | 3 elements | 88.0 | 80.6 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 126.2 | 115.2 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,297.2 | 59,576.9 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,143.3 | 1,019.7 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 882.0 | 784.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,013.3 | 891.4 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.1 | 168.1 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,160.2 | 47,374.6 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 245.7 | 211.3 | 1.16× faster |
| bitwise and | 1,024 elements | 419.7 | 358.2 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 164.5 | 139.6 | 1.18× faster |
| Array method: reshape | 1,024 elements | 150.7 | 127.8 | 1.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 980.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,262.0 | 1,868.5 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 169.4 | 139.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 169.5 | 139.6 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,078.0 | 882.0 | 1.22× faster |
| Array method: transpose | 3 elements | 163.1 | 133.2 | 1.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 787.0 | 639.5 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,065.0 | 1,671.5 | 1.24× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 980.0 | 784.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 980.0 | 784.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 697.9 | 548.4 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,377.0 | 1,082.0 | 1.27× faster |
| Array method: ravel | 3 elements | 102.0 | 79.5 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 885.0 | 689.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 885.0 | 689.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 882.0 | 686.5 | 1.28× faster |
| Array method: ravel | 1,024 elements | 102.4 | 79.7 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 885.0 | 688.5 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 885.0 | 688.5 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 885.0 | 688.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 885.0 | 688.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,082.0 | 836.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,274.0 | 980.5 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,279.0 | 984.0 | 1.30× faster |
| iterable | 3 elements | 96.7 | 73.8 | 1.31× faster |
| zeros | 1,024 elements | 177.8 | 135.0 | 1.32× faster |
| iterable | 1,024 elements | 97.2 | 73.8 | 1.32× faster |
| in-place power | 3 elements | 797.0 | 598.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 882.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 885.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,967.0 | 1,475.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 787.0 | 590.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.5 | 882.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,176.5 | 882.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 981.0 | 735.0 | 1.33× faster |
| Array method: reshape | 3 elements | 150.4 | 111.2 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.8 | 294.1 | 1.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,644.0 | 9,311.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,475.0 | 1,081.0 | 1.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,082.0 | 787.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,082.0 | 787.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 784.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 784.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 784.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 784.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,078.0 | 784.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,078.5 | 784.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,078.5 | 784.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,079.0 | 784.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,082.0 | 786.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,372.0 | 980.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,372.0 | 980.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,377.0 | 983.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 10,999.7 | 7,842.9 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,135.0 | 5,783.0 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,135.0 | 5,783.0 | 1.41× faster |
| count nonzero | 1,024 elements | 434.4 | 308.7 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 10,950.6 | 7,764.3 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,016.0 | 1,426.0 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 836.0 | 590.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,234.0 | 5,783.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 980.0 | 687.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 980.0 | 687.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 980.0 | 686.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 980.0 | 686.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 980.0 | 686.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 980.0 | 686.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 980.0 | 686.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 980.0 | 686.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 980.5 | 686.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 984.0 | 688.0 | 1.43× faster |
| greater equal | 1,024 elements | 360.9 | 252.2 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 628.2 | 438.7 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,171.8 | 7,798.7 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 428.7 | 299.1 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,131.0 | 787.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,127.0 | 784.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,127.5 | 784.0 | 1.44× faster |
| random.seed | seed value | 1,168.3 | 809.7 | 1.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,739.9 | 4,661.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,574.0 | 1,082.0 | 1.45× faster |
| maximum | 1,024 elements | 408.8 | 280.5 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 735.5 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 735.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 735.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 735.5 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 735.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 735.0 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,079.0 | 735.5 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.0 | 931.5 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,372.0 | 931.5 | 1.47× faster |
| sqrt | 1,024 elements | 489.3 | 332.0 | 1.47× faster |
| isnan | 1,024 elements | 306.2 | 207.5 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 618.1 | 418.8 | 1.48× faster |
| empty | 3 elements | 122.4 | 82.3 | 1.49× faster |
| equal | 1,024 elements | 372.0 | 249.8 | 1.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,065.0 | 1,377.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 885.0 | 590.1 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 885.0 | 590.1 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 885.0 | 590.1 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 784.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 784.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 784.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 784.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 784.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 882.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 784.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,176.0 | 784.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,176.0 | 784.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,176.0 | 784.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,176.0 | 784.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,176.0 | 784.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 885.0 | 590.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,180.5 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.5 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,180.5 | 787.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 885.0 | 590.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 885.0 | 590.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 885.0 | 590.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 786.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 786.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 786.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 786.5 | 1.50× faster |
| in-place floor divide | 3 elements | 898.0 | 598.5 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 885.5 | 590.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,180.5 | 786.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.5 | 786.5 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,476.0 | 983.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 898.0 | 598.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 898.0 | 598.0 | 1.50× faster |
| in-place left shift | 3 elements | 898.0 | 598.0 | 1.50× faster |
| in-place right shift | 3 elements | 898.0 | 598.0 | 1.50× faster |
| add | 1,024 elements | 395.9 | 263.6 | 1.50× faster |
| fabs | 3 elements | 209.0 | 139.1 | 1.50× faster |
| isinf | 1,024 elements | 309.7 | 206.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,487.7 | 1,641.6 | 1.52× faster |
| float64 | scalar 3 | 108.2 | 71.3 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.8 | 269.2 | 1.52× faster |
| float64 | scalar 1,024 | 107.7 | 70.8 | 1.52× faster |
| var | 3 elements | 4,045.4 | 2,655.6 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 578.3 | 378.9 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,337.0 | 2,841.5 | 1.53× faster |
| nvarray | 3 elements | 124.7 | 81.7 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 289.1 | 189.4 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.0 | 833.5 | 1.53× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,485.5 | 4,232.3 | 1.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,127.5 | 735.0 | 1.53× faster |
| sqrt out | 512 elements | 421.4 | 274.5 | 1.54× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 983.0 | 639.5 | 1.54× faster |
| ndim | 1,024 elements | 137.6 | 89.3 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,253.0 | 4,705.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.9 | 239.3 | 1.54× faster |
| greater | 1,024 elements | 369.2 | 238.7 | 1.55× faster |
| var | 1,024 elements | 4,825.9 | 3,119.9 | 1.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 478.6 | 309.1 | 1.55× faster |
| nvarray | 1,024 elements | 186.7 | 120.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,038.0 | 1,960.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 309.1 | 199.4 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,917.2 | 3,166.7 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 588.2 | 378.8 | 1.55× faster |
| floor divide | 1,024 elements | 4,087.9 | 2,631.3 | 1.55× faster |
| multiply | 1,024 elements | 412.5 | 265.4 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,372.0 | 882.5 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 418.7 | 269.2 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,372.0 | 882.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 882.0 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 1,615.2 | 1,036.9 | 1.56× faster |
| random.rand | 1,024 elements | 3,608.3 | 2,312.8 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,225.5 | 784.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 359.0 | 229.4 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 687.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 687.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,078.0 | 687.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.5 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 686.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.5 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,082.0 | 689.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,078.5 | 686.5 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.0 | 209.4 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 686.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 686.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,164.0 | 1,377.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,097.0 | 698.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,097.0 | 698.0 | 1.57× faster |
| in-place right shift | 1,024 elements | 1,097.0 | 698.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,079.0 | 686.5 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,078.5 | 686.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,079.0 | 686.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 934.5 | 590.0 | 1.58× faster |
| in-place bitwise and | 3 elements | 947.5 | 598.0 | 1.58× faster |
| take | 1,024 elements | 1,227.3 | 773.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 410.0 | 258.0 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 967.1 | 608.2 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 428.7 | 269.1 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 588.3 | 368.9 | 1.59× faster |
| operator.xor | 1,024 elements | 450.1 | 282.1 | 1.60× faster |
| Output reuse: fmin | 512 × 3, float64 | 747.8 | 468.6 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 735.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 735.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 737.5 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,360.0 | 1,475.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,196.0 | 747.5 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 360.7 | 225.3 | 1.60× faster |
| indices | 32 × 32 | 1,980.3 | 1,235.3 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,907.4 | 3,048.7 | 1.61× faster |
| Output reuse: degrees | 8 × 3, float64 | 289.2 | 179.4 | 1.61× faster |
| fmax | 1,024 elements | 381.5 | 236.4 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,065.0 | 1,278.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,065.0 | 1,278.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,278.0 | 787.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,278.5 | 787.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,278.5 | 787.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,278.0 | 786.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,274.0 | 784.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.0 | 784.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 784.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,274.0 | 784.0 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,274.0 | 784.0 | 1.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 259.3 | 159.5 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,278.0 | 786.0 | 1.63× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,278.0 | 786.0 | 1.63× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,275.0 | 784.0 | 1.63× faster |
| radians | 3 elements | 197.5 | 121.1 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,049.0 | 1,869.0 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 369.1 | 226.2 | 1.63× faster |
| array | 3 elements | 202.4 | 124.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,458.5 | 5,783.0 | 1.64× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,213.4 | 4,406.8 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,037.0 | 4,901.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 374.8 | 228.4 | 1.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,131.0 | 689.0 | 1.64× faster |
| arcsin | 1,024 elements | 3,788.6 | 2,307.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,262.0 | 1,377.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,262.0 | 1,377.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,262.0 | 1,377.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,507.0 | 5,783.0 | 1.64× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,508.0 | 5,783.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,362.0 | 2,646.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,362.0 | 2,646.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.0 | 199.4 | 1.65× faster |
| deg2rad | 3 elements | 198.4 | 120.2 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,230.1 | 1,349.9 | 1.65× faster |
| Output reuse: floor | 512 × 3, float64 | 428.7 | 259.2 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 428.7 | 259.2 | 1.65× faster |
| minimum | 1,024 elements | 435.7 | 263.1 | 1.66× faster |
| Array method: copy | 1,024 elements | 296.3 | 178.5 | 1.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 319.8 | 192.6 | 1.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,036.0 | 7,841.5 | 1.66× faster |
| Array method: copy | 3 elements | 156.9 | 94.2 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.0 | 882.5 | 1.67× faster |
| sin out | 8 elements | 294.0 | 176.5 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 983.0 | 590.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 448.6 | 269.2 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 498.5 | 299.1 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 349.0 | 209.4 | 1.67× faster |
| isfinite | 1,024 elements | 302.7 | 181.5 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 379.3 | 227.2 | 1.67× faster |
| fmin | 1,024 elements | 386.0 | 230.9 | 1.67× faster |
| arctan | 1,024 elements | 3,147.3 | 1,876.1 | 1.68× faster |
| bincount | 3 elements | 248.9 | 148.1 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,743.0 | 4,607.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 587.1 | 349.2 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,147.0 | 1,869.0 | 1.68× faster |
| degrees | 3 elements | 185.3 | 109.9 | 1.69× faster |
| sqrt out | 8 elements | 264.6 | 156.8 | 1.69× faster |
| Array method: flatten | 3 elements | 159.7 | 94.6 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.8 | 448.7 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,327.5 | 786.0 | 1.69× faster |
| less equal | 1,024 elements | 375.2 | 221.9 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 637.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,164.0 | 1,278.0 | 1.69× faster |
| rint | 1,024 elements | 328.1 | 193.5 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 279.2 | 164.6 | 1.70× faster |
| concatenate | 3 elements | 320.2 | 188.5 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.9 | 199.4 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,666.0 | 980.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 762.8 | 448.7 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 508.5 | 299.1 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 378.9 | 222.8 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,672.0 | 983.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,667.0 | 980.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 391.7 | 229.6 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,703.0 | 5,685.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 303.5 | 177.7 | 1.71× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,626.1 | 2,701.9 | 1.71× faster |
| bitwise xor | 1,024 elements | 419.5 | 245.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 457.7 | 267.3 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.0 | 689.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 689.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 689.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.0 | 689.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,180.0 | 689.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.5 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.5 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.5 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.5 | 689.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,196.0 | 698.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,196.1 | 698.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,360.0 | 1,377.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,352.0 | 1,372.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,352.0 | 1,372.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.0 | 686.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 686.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.9 | 209.3 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 1,372.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.5 | 686.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.5 | 686.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,180.0 | 688.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,180.0 | 688.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,360.0 | 1,376.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 688.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 688.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,180.0 | 688.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,177.0 | 686.0 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,180.5 | 688.0 | 1.72× faster |
| mod | 3 elements | 224.9 | 131.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,914.3 | 4,022.9 | 1.72× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 428.7 | 249.2 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 382.5 | 222.2 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,940.0 | 4,607.0 | 1.72× faster |
| log1p | 3 elements | 215.9 | 125.2 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 448.8 | 259.5 | 1.73× faster |
| zeros | 3 elements | 136.4 | 78.8 | 1.73× faster |
| Array method: all | 1,024 elements | 709.7 | 409.7 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,548.0 | 1,470.5 | 1.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,278.0 | 737.5 | 1.73× faster |
| rad2deg | 3 elements | 199.9 | 115.0 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,927.3 | 3,409.8 | 1.74× faster |
| remainder | 3 elements | 211.7 | 121.5 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,131.0 | 649.1 | 1.74× faster |
| arcsinh | 1,024 elements | 6,003.9 | 3,445.5 | 1.74× faster |
| Output reuse: divmod | 8 × 3, float64 | 712.9 | 408.8 | 1.74× faster |
| isscalar | 3 elements | 451.8 | 258.8 | 1.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,438.5 | 5,979.0 | 1.75× faster |
| ndim | 3 elements | 152.6 | 87.3 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,376.0 | 787.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,372.0 | 784.5 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,377.0 | 787.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,377.0 | 787.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.1 | 159.5 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,372.0 | 784.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,372.0 | 784.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,058.0 | 1,176.0 | 1.75× faster |
| signbit | 1,024 elements | 287.2 | 164.1 | 1.75× faster |
| bitwise or | 1,024 elements | 440.9 | 251.9 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,058.5 | 1,176.0 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 279.2 | 159.5 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,059.0 | 1,176.0 | 1.75× faster |
| log | 3 elements | 208.5 | 118.7 | 1.76× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,214.0 | 5,243.5 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,662.0 | 944.1 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,973.1 | 5,094.7 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 403.4 | 229.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 528.4 | 299.1 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,254.0 | 1,274.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,262.0 | 1,278.5 | 1.77× faster |
| trunc | 1,024 elements | 386.5 | 218.4 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,255.0 | 1,274.0 | 1.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,312.0 | 5,244.0 | 1.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,664.0 | 6,567.0 | 1.78× faster |
| not equal | 1,024 elements | 399.9 | 224.6 | 1.78× faster |
| fmin.different | 1,024 elements | 368.0 | 206.5 | 1.78× faster |
| arcsin | 3 elements | 217.9 | 122.2 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,745.6 | 2,098.7 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 249.2 | 139.6 | 1.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,225.5 | 686.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,451.0 | 1,372.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.5 | 686.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,117.0 | 2,303.5 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 339.0 | 189.4 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 400.1 | 223.1 | 1.79× faster |
| concatenate | 1,024 elements | 591.0 | 329.1 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 269.2 | 149.6 | 1.80× faster |
| Output reuse: invert | 8 × 3, int64 | 269.2 | 149.6 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,529.0 | 1,961.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 358.9 | 199.4 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,704.0 | 5,391.0 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 538.4 | 299.1 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 269.2 | 149.5 | 1.80× faster |
| empty | 1,024 elements | 159.0 | 88.3 | 1.80× faster |
| Output reuse: isnan | 8 × 3, float64 | 279.2 | 154.6 | 1.81× faster |
| fmax | 3 elements | 233.9 | 129.2 | 1.81× faster |
| where(condition): 1d | 8 elements | 285.2 | 157.4 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 289.1 | 159.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,852.0 | 1,573.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,852.0 | 1,573.0 | 1.81× faster |
| size | 1,024 elements | 171.1 | 94.3 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 435.1 | 239.5 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,545.4 | 847.5 | 1.82× faster |
| integer add | 3 elements, int64 | 218.2 | 119.6 | 1.82× faster |
| divide | 3 elements | 216.0 | 118.3 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 528.4 | 289.1 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,429.5 | 4,607.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 538.4 | 294.2 | 1.83× faster |
| true divide | 1,024 elements | 427.4 | 233.5 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,078.0 | 588.5 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 588.5 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,081.0 | 590.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 402.7 | 219.7 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,156.0 | 1,176.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 588.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.0 | 588.0 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 329.1 | 179.5 | 1.83× faster |
| true divide | 3 elements | 219.1 | 119.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,082.0 | 590.1 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,082.0 | 590.0 | 1.83× faster |
| rint | 3 elements | 205.0 | 111.7 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,282.5 | 4,509.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 348.9 | 189.4 | 1.84× faster |
| fmin | 3 elements | 230.9 | 125.2 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,352.0 | 1,275.0 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,360.0 | 1,279.0 | 1.85× faster |
| divide | 1,024 elements | 429.8 | 232.9 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.5 | 637.5 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,529.0 | 1,911.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 1,274.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.5 | 637.0 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 498.5 | 269.2 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 498.5 | 269.2 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,802.0 | 5,293.0 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 757.7 | 408.7 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,548.0 | 1,372.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.0 | 686.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.0 | 686.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.0 | 686.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,278.0 | 688.0 | 1.86× faster |
| sinh | 3 elements | 253.8 | 136.6 | 1.86× faster |
| subtract | 1,024 elements | 414.8 | 223.2 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 548.4 | 294.2 | 1.86× faster |
| Output reuse: floor | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,744.5 | 1,471.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,744.0 | 1,470.0 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 279.1 | 149.5 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 279.1 | 149.5 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,744.5 | 1,470.0 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 279.2 | 149.5 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 279.2 | 149.5 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 279.2 | 149.5 | 1.87× faster |
| hypot | 3 elements | 213.8 | 114.2 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,940.0 | 1,569.0 | 1.87× faster |
| operator.divmod | 3 elements | 490.8 | 261.9 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,327.6 | 708.1 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,292.0 | 5,489.0 | 1.88× faster |
| integer add | 1,024 elements, int64 | 433.0 | 230.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,940.5 | 1,568.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,941.0 | 1,568.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,941.0 | 1,568.0 | 1.88× faster |
| Arguments: transpose axes | 512 × 3, float64 | 448.7 | 239.2 | 1.88× faster |
| copy | 1,024 elements | 438.4 | 233.4 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,214.0 | 4,901.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,401.5 | 1,274.0 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 847.4 | 448.7 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,997.0 | 5,292.5 | 1.89× faster |
| Output reuse: exp | 512 × 3, float64 | 4,616.2 | 2,442.8 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 358.9 | 189.5 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 358.9 | 189.5 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.9 | 189.4 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.9 | 189.4 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,919.5 | 4,705.0 | 1.90× faster |
| integer multiply | 1,024 elements, int64 | 609.6 | 321.5 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 548.4 | 289.2 | 1.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,369.0 | 8,626.0 | 1.90× faster |
| in-place mod | 3 elements | 947.5 | 499.0 | 1.90× faster |
| unique: return counts | 512 elements | 6,097.4 | 3,210.9 | 1.90× faster |
| copy | 3 elements | 270.8 | 142.6 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.9 | 199.4 | 1.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,888.0 | 9,409.5 | 1.90× faster |
| integer operator.equal | 1,024 elements, int64 | 415.8 | 218.6 | 1.90× faster |
| integer subtract | 3 elements, int64 | 220.3 | 115.4 | 1.91× faster |
| interp.periodic | 1,024 elements | 21,990.1 | 11,515.9 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,059.0 | 1,078.0 | 1.91× faster |
| square | 3 elements | 211.9 | 110.7 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,920.0 | 4,655.5 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,131.0 | 590.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,262.0 | 1,180.0 | 1.92× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 688.0 | 358.9 | 1.92× faster |
| random.uniform | 1,024 elements | 4,582.6 | 2,387.6 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,705.0 | 2,451.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.5 | 1,274.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,274.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,274.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,274.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,451.0 | 1,274.0 | 1.92× faster |
| exp | 1,024 elements | 3,079.0 | 1,600.3 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 341.8 | 177.5 | 1.93× faster |
| logical xor | 3 elements | 223.6 | 116.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,647.0 | 1,373.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,655.0 | 1,377.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,655.0 | 1,377.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 1,372.0 | 1.93× faster |
| exp | 3 elements | 227.4 | 117.7 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 289.1 | 149.5 | 1.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,881.0 | 3,038.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 917.3 | 473.6 | 1.94× faster |
| arctan2 | 3 elements | 233.0 | 119.8 | 1.94× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 368.9 | 189.4 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.9 | 189.4 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 388.8 | 199.4 | 1.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 207.2 | 106.0 | 1.95× faster |
| logical or | 1,024 elements | 692.1 | 353.5 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 468.6 | 239.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,802.5 | 2,451.0 | 1.96× faster |
| logical or | 3 elements | 227.0 | 115.8 | 1.96× faster |
| where(condition): 1d | 512 elements | 983.4 | 501.6 | 1.96× faster |
| Output reuse: invert | 512 × 3, int64 | 508.4 | 259.2 | 1.96× faster |
| empty like | 3 elements | 185.0 | 94.3 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.5 | 1,274.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,695.5 | 1,373.0 | 1.96× faster |
| logical and | 1,024 elements | 701.7 | 356.2 | 1.97× faster |
| size | 3 elements | 173.0 | 87.8 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 707.9 | 359.0 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 707.8 | 358.9 | 1.97× faster |
| Array method: astype | 3 elements | 205.7 | 104.2 | 1.97× faster |
| integer divmod | 3 elements, int64 | 507.7 | 257.1 | 1.97× faster |
| negative | 1,024 elements | 346.8 | 175.3 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,312.0 | 4,705.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,703.0 | 4,901.0 | 1.98× faster |
| Array method: min | 1,024 elements | 406.5 | 204.6 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,545.0 | 8,822.0 | 1.99× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,251.2 | 628.1 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,286.2 | 3,150.6 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 589.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.0 | 588.5 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,180.0 | 590.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,377.0 | 689.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,332.0 | 1,667.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,548.0 | 1,274.5 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,549.0 | 1,275.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 358.9 | 179.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,409.0 | 4,705.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,744.0 | 1,372.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,156.0 | 1,078.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,548.0 | 1,274.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,548.0 | 1,274.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.0 | 686.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,548.0 | 1,274.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,978.0 | 5,489.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,655.0 | 1,327.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,770.0 | 885.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,180.0 | 590.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,180.0 | 590.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,262.0 | 1,131.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 590.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 398.8 | 199.4 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 398.8 | 199.4 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,950.5 | 1,475.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 518.5 | 259.2 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 1,666.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,549.0 | 1,274.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,157.0 | 1,078.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,377.0 | 688.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,377.0 | 688.0 | 2.00× faster |
| isscalar | 1,024 elements | 452.8 | 225.9 | 2.00× faster |
| integer divide | 1,024 elements, int64 | 1,084.4 | 540.3 | 2.01× faster |
| log10 | 3 elements | 216.4 | 107.7 | 2.01× faster |
| absolute | 1,024 elements | 345.7 | 172.0 | 2.01× faster |
| right shift | 3 elements | 214.5 | 106.6 | 2.01× faster |
| square | 1,024 elements | 357.6 | 177.5 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,357.8 | 1,666.0 | 2.02× faster |
| arctan | 3 elements | 207.0 | 102.7 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,052.3 | 521.2 | 2.02× faster |
| abs | 1,024 elements | 348.4 | 171.8 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 628.1 | 309.1 | 2.03× faster |
| integer pow | 3 elements, int64 | 224.6 | 110.4 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 588.2 | 289.1 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,100.5 | 540.8 | 2.03× faster |
| signbit | 3 elements | 207.0 | 101.7 | 2.04× faster |
| logical not | 3 elements | 189.3 | 92.9 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 792.6 | 388.8 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,597.5 | 1,274.0 | 2.04× faster |
| integer power | 3 elements, int64 | 218.8 | 107.3 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,213.0 | 4,509.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 468.6 | 229.3 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 432.7 | 211.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 428.7 | 209.3 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 231.9 | 112.8 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 219.0 | 106.4 | 2.06× faster |
| left shift | 3 elements | 219.7 | 106.6 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,235.0 | 1,568.5 | 2.06× faster |
| floor | 1,024 elements | 348.3 | 168.8 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,508.0 | 4,607.0 | 2.06× faster |
| ceil | 1,024 elements | 331.4 | 160.5 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 238.0 | 115.1 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,724.0 | 4,215.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,852.0 | 1,377.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,528.0 | 4,117.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 235.9 | 113.8 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,136.0 | 3,921.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,646.0 | 1,275.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.0 | 1,275.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,647.0 | 1,274.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,646.0 | 1,274.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,646.5 | 1,274.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,646.5 | 1,274.0 | 2.08× faster |
| isfinite | 3 elements | 214.4 | 103.2 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,647.0 | 1,274.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.0 | 1,274.0 | 2.08× faster |
| isinf | 3 elements | 208.5 | 100.2 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,014.0 | 967.1 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,985.1 | 2,392.9 | 2.08× faster |
| logical not | 1,024 elements | 617.0 | 296.1 | 2.08× faster |
| logical and | 3 elements | 227.3 | 109.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,214.0 | 4,410.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,262.0 | 1,082.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,254.0 | 1,078.0 | 2.09× faster |
| bitwise or | 3 elements | 216.7 | 103.4 | 2.10× faster |
| operator.right shift | 1,024 elements | 522.3 | 249.2 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 234.8 | 112.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,163.7 | 555.0 | 2.10× faster |
| Output reuse: tan | 512 × 3, float64 | 5,812.6 | 2,771.7 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,430.0 | 4,019.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,430.0 | 4,018.0 | 2.10× faster |
| expm1 | 1,024 elements | 3,427.1 | 1,633.2 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 435.9 | 207.7 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 628.1 | 299.1 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,058.0 | 980.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,234.0 | 3,920.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,059.0 | 980.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,059.0 | 980.0 | 2.10× faster |
| integer maximum | 3 elements, int64 | 225.9 | 107.5 | 2.10× faster |
| isnan | 3 elements | 213.9 | 101.7 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.8 | 189.4 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 398.8 | 189.4 | 2.11× faster |
| tan | 3 elements | 203.7 | 96.5 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,862.0 | 882.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,862.5 | 882.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,863.0 | 882.0 | 2.11× faster |
| arcsinh | 3 elements | 250.8 | 118.7 | 2.11× faster |
| Array method: astype | 1,024 elements | 417.6 | 197.6 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 914.6 | 432.7 | 2.11× faster |
| trunc | 3 elements | 247.8 | 117.2 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,695.5 | 1,274.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,695.5 | 1,274.0 | 2.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 717.9 | 339.0 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 246.5 | 116.2 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,344.0 | 1,574.0 | 2.12× faster |
| copysign | 1,024 elements | 628.4 | 295.7 | 2.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,499.5 | 1,176.0 | 2.13× faster |
| log1p | 1,024 elements | 4,472.3 | 2,102.0 | 2.13× faster |
| sign | 1,024 elements | 649.9 | 304.7 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,303.5 | 1,078.5 | 2.14× faster |
| less equal | 3 elements | 212.5 | 99.2 | 2.14× faster |
| fromiter | 3 elements | 418.1 | 195.1 | 2.14× faster |
| shape | 3 elements | 156.1 | 72.8 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 367.3 | 171.1 | 2.15× faster |
| left shift | 1,024 elements | 468.7 | 218.2 | 2.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,370.0 | 5,293.0 | 2.15× faster |
| maximum | 3 elements | 226.2 | 105.2 | 2.15× faster |
| Array method: max | 1,024 elements | 410.1 | 190.6 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,744.0 | 1,275.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,377.0 | 639.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,744.0 | 1,274.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,744.0 | 1,274.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,744.5 | 1,274.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,745.0 | 1,274.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,745.0 | 1,274.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,745.0 | 1,274.0 | 2.15× faster |
| bitwise xor | 3 elements | 203.2 | 94.2 | 2.16× faster |
| sin | 3 elements | 205.8 | 95.3 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.5 | 1,225.5 | 2.16× faster |
| Output reuse: power | 512 × 3, float64 | 8,958.2 | 4,147.6 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,647.0 | 1,225.5 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,336.0 | 618.1 | 2.16× faster |
| frombuffer.writable | 3 elements | 157.6 | 72.8 | 2.16× faster |
| integer greater | 3 elements, int64 | 215.0 | 99.3 | 2.17× faster |
| right shift | 1,024 elements | 513.3 | 237.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 388.8 | 179.5 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,548.0 | 1,176.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,548.0 | 1,176.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,548.0 | 1,176.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,548.0 | 1,176.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,557.0 | 1,180.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,549.0 | 1,176.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,549.0 | 1,176.0 | 2.17× faster |
| arccos | 3 elements | 203.4 | 93.8 | 2.17× faster |
| integer mod | 3 elements, int64 | 221.8 | 102.2 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,998.0 | 4,606.0 | 2.17× faster |
| integer multiply | 3 elements, int64 | 238.9 | 110.0 | 2.17× faster |
| column stack | 1,024 elements | 1,556.9 | 716.6 | 2.17× faster |
| fmin.different | 3 elements | 211.5 | 97.3 | 2.17× faster |
| integer operator.subtract | 3 elements, int64 | 236.0 | 108.5 | 2.18× faster |
| empty like | 1,024 elements | 205.5 | 94.3 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,047.0 | 4,607.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,352.0 | 1,078.0 | 2.18× faster |
| integer not equal | 3 elements, int64 | 222.7 | 101.9 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 872.3 | 398.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,254.0 | 1,029.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,254.5 | 1,029.5 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,924.3 | 877.4 | 2.19× faster |
| integer negative | 3 elements, int64 | 199.8 | 90.9 | 2.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,316.1 | 598.2 | 2.20× faster |
| invert | 1,024 elements | 402.1 | 182.2 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 902.3 | 408.8 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,390.0 | 4,705.0 | 2.21× faster |
| not equal | 3 elements | 225.5 | 101.9 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,049.0 | 1,377.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,038.0 | 1,372.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,077.0 | 2,744.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,096.0 | 4,558.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,039.0 | 1,372.0 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.7 | 184.4 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,960.0 | 882.0 | 2.22× faster |
| invert | 3 elements | 198.6 | 89.2 | 2.23× faster |
| bitwise invert | 3 elements | 198.2 | 89.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 204.7 | 91.9 | 2.23× faster |
| bitwise not | 3 elements | 198.2 | 88.9 | 2.23× faster |
| operator.floordiv | 3 elements | 234.8 | 105.3 | 2.23× faster |
| sign | 3 elements | 203.6 | 91.2 | 2.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,863.0 | 833.5 | 2.24× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 892.3 | 398.8 | 2.24× faster |
| integer equal | 3 elements, int64 | 229.8 | 102.7 | 2.24× faster |
| floor divide | 3 elements | 250.1 | 111.7 | 2.24× faster |
| operator.right shift | 3 elements | 243.7 | 108.8 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,502.5 | 1,116.7 | 2.24× faster |
| operator.left shift | 1,024 elements | 488.8 | 218.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,340.5 | 4,607.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,782.0 | 4,803.0 | 2.24× faster |
| positive | 3 elements | 200.8 | 89.4 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,770.0 | 787.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,795.0 | 798.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,529.0 | 1,568.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,764.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,764.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,764.0 | 784.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,646.0 | 1,176.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,646.0 | 1,176.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,764.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,764.0 | 784.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,764.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,765.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,765.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,765.0 | 784.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,765.0 | 784.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,765.0 | 784.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,771.0 | 786.5 | 2.25× faster |
| atleast 1d | 3 elements | 176.5 | 78.3 | 2.25× faster |
| Output reuse: power | 8 × 3, float64 | 528.4 | 234.3 | 2.26× faster |
| greater | 3 elements | 223.3 | 99.0 | 2.26× faster |
| atleast 1d | 1,024 elements | 174.5 | 77.3 | 2.26× faster |
| integer less | 3 elements, int64 | 231.7 | 102.6 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 199.0 | 88.1 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 934.2 | 413.1 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,312.0 | 4,117.0 | 2.26× faster |
| equal | 3 elements | 227.0 | 100.3 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 234.3 | 103.5 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 248.5 | 109.6 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,451.0 | 1,079.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,078.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,451.0 | 1,078.0 | 2.27× faster |
| integer less equal | 3 elements, int64 | 251.1 | 110.4 | 2.27× faster |
| integer abs | 3 elements, int64 | 204.5 | 89.9 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 453.7 | 199.4 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.7 | 179.4 | 2.28× faster |
| greater equal | 3 elements | 248.6 | 108.9 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 402.7 | 176.4 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,352.0 | 1,029.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,137.0 | 1,372.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 247.0 | 107.8 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 388.9 | 169.5 | 2.29× faster |
| cos | 3 elements | 212.2 | 92.4 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,586.0 | 4,607.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,585.5 | 4,606.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,254.0 | 980.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,254.0 | 980.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,254.0 | 980.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,254.5 | 980.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,255.0 | 980.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 207.4 | 90.1 | 2.30× faster |
| Output reuse: log | 512 × 3, float64 | 4,825.5 | 2,093.7 | 2.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 598.2 | 259.2 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,950.0 | 1,278.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,941.0 | 1,274.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,819.0 | 787.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,813.5 | 784.0 | 2.31× faster |
| squeeze | 1 × 16 × 64 | 218.4 | 94.3 | 2.32× faster |
| 3D vector unary plus | pre-existing rows | 205.1 | 88.4 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,382.9 | 1,026.9 | 2.32× faster |
| vstack | 1,024 elements | 1,418.3 | 610.9 | 2.32× faster |
| less | 3 elements | 233.1 | 100.4 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,173.0 | 6,959.0 | 2.32× faster |
| log2 | 3 elements | 239.9 | 103.2 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 406.9 | 175.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,488.0 | 4,509.0 | 2.33× faster |
| expm1 | 3 elements | 242.4 | 104.2 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,376.0 | 590.5 | 2.33× faster |
| operator.xor | 3 elements | 242.6 | 104.1 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,065.0 | 885.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,065.0 | 885.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 894.9 | 383.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,745.0 | 1,176.0 | 2.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 251.6 | 107.6 | 2.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,146.6 | 488.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,586.0 | 4,509.0 | 2.35× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 248.4 | 105.8 | 2.35× faster |
| sqrt | 3 elements | 194.9 | 83.0 | 2.35× faster |
| arccos | 1,024 elements | 3,913.9 | 1,666.7 | 2.35× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,685.9 | 1,994.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,960.0 | 833.5 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 398.8 | 169.5 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.8 | 169.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,390.0 | 4,411.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,234.5 | 1,373.0 | 2.36× faster |
| result type | 1,024 elements | 153.4 | 65.1 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,703.5 | 4,117.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,235.0 | 1,372.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 917.3 | 388.8 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,536.5 | 4,459.5 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,557.0 | 1,082.0 | 2.36× faster |
| abs | 3 elements | 195.7 | 82.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,548.5 | 1,078.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,548.5 | 1,078.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,549.0 | 1,078.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,549.0 | 1,078.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,508.0 | 4,019.0 | 2.37× faster |
| result type | 3 elements | 153.1 | 64.7 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 231.8 | 97.8 | 2.37× faster |
| negative | 3 elements | 201.3 | 84.9 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,862.0 | 784.5 | 2.37× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,561.3 | 4,027.9 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,863.0 | 784.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,862.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,862.0 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,862.5 | 784.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,862.5 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,862.5 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,862.5 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,862.5 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,862.5 | 784.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,863.0 | 784.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,868.0 | 786.0 | 2.38× faster |
| Array method: max | 3 elements | 327.9 | 137.8 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 384.4 | 161.5 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 403.8 | 169.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.0 | 1,275.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 246.9 | 103.6 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,049.0 | 1,279.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.0 | 1,274.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.0 | 1,274.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,229.0 | 1,770.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,229.0 | 1,770.0 | 2.39× faster |
| shape | 1,024 elements | 156.1 | 65.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,391.0 | 2,255.0 | 2.39× faster |
| atleast 2d | 3 elements | 337.6 | 141.1 | 2.39× faster |
| hypot | 1,024 elements | 3,580.1 | 1,492.7 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,352.0 | 980.0 | 2.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,115.0 | 5,881.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,360.5 | 983.0 | 2.40× faster |
| absolute | 3 elements | 201.5 | 83.9 | 2.40× faster |
| power | 1,024 elements | 5,743.2 | 2,391.2 | 2.40× faster |
| pow | 3 elements | 240.4 | 99.8 | 2.41× faster |
| Output reuse: add | 8 × 3, float64 | 408.7 | 169.5 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 248.9 | 103.2 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 241.0 | 99.9 | 2.41× faster |
| integer operator.absolute | 3 elements, int64 | 197.6 | 81.8 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,852.0 | 1,180.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 203.3 | 84.1 | 2.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,018.0 | 3,725.0 | 2.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 4,509.0 | 1,862.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,087.5 | 1,274.0 | 2.42× faster |
| bitwise not | 1,024 elements | 399.3 | 164.7 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 205.2 | 84.6 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 242.8 | 100.1 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 385.2 | 158.7 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,372.0 | 2.43× faster |
| bitwise invert | 1,024 elements | 400.8 | 165.0 | 2.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 678.0 | 279.1 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,333.0 | 1,372.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,333.0 | 1,372.0 | 2.43× faster |
| log | 1,024 elements | 3,259.5 | 1,341.5 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,344.0 | 1,376.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 251.0 | 103.2 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 214.3 | 88.0 | 2.44× faster |
| bitwise and | 3 elements | 240.7 | 98.8 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,911.5 | 784.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,911.5 | 784.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,911.5 | 784.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,139.2 | 3,747.7 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,989.5 | 1,225.5 | 2.44× faster |
| power | 3 elements | 240.1 | 98.4 | 2.44× faster |
| count nonzero | 3 elements | 196.0 | 80.3 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 403.7 | 165.3 | 2.44× faster |
| reshape | 3 elements | 469.3 | 192.0 | 2.44× faster |
| divmod | 1,024 elements | 4,552.0 | 1,860.0 | 2.45× faster |
| transpose | 16 × 64 | 267.3 | 109.2 | 2.45× faster |
| atleast 2d | 1,024 elements | 328.6 | 134.2 | 2.45× faster |
| arange | 3 elements | 242.5 | 99.0 | 2.45× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,018.0 | 3,675.5 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,646.5 | 1,078.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,646.0 | 1,078.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,646.0 | 1,078.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,656.0 | 1,082.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,430.0 | 3,431.0 | 2.46× faster |
| pow | 1,024 elements | 6,317.1 | 2,569.1 | 2.46× faster |
| integer remainder | 3 elements, int64 | 241.7 | 98.2 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,136.0 | 1,274.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,136.0 | 1,274.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,136.0 | 1,274.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,136.0 | 1,274.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,274.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,137.0 | 1,274.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,137.0 | 1,274.0 | 2.46× faster |
| log2 | 1,024 elements | 3,401.1 | 1,380.4 | 2.46× faster |
| floor | 3 elements | 200.6 | 81.4 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,821.0 | 3,577.5 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 418.7 | 169.5 | 2.47× faster |
| bool | scalar 3 | 157.6 | 63.8 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,117.0 | 1,666.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,549.0 | 1,029.5 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 214.8 | 86.7 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,056.8 | 426.4 | 2.48× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,018.0 | 3,627.0 | 2.49× faster |
| bool | scalar 1,024 | 159.1 | 63.8 | 2.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,960.5 | 785.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,960.0 | 784.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,960.0 | 784.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,960.0 | 784.5 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 980.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,967.0 | 787.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,821.0 | 3,529.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,821.0 | 3,528.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,960.0 | 784.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 398.8 | 159.5 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,695.5 | 1,078.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,205.5 | 882.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,205.5 | 882.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,960.5 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,960.5 | 784.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,960.5 | 784.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,451.0 | 980.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,451.0 | 980.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,961.0 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,961.0 | 784.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,961.0 | 784.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,459.0 | 983.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,966.5 | 786.0 | 2.50× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 963.8 | 383.5 | 2.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,332.0 | 1,323.5 | 2.52× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,880.0 | 4,313.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,559.4 | 1,410.7 | 2.52× faster |
| 3D vector negation | pre-existing rows | 210.1 | 82.9 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,235.0 | 1,274.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,235.0 | 1,274.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,235.0 | 1,274.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,235.0 | 1,274.0 | 2.54× faster |
| operator.divmod | 1,024 elements | 1,751.6 | 689.5 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,090.0 | 428.7 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,744.0 | 1,079.0 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,753.0 | 1,081.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,745.0 | 1,078.0 | 2.55× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,345.9 | 528.4 | 2.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,371.0 | 2,499.5 | 2.55× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 967.1 | 378.9 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 967.1 | 378.8 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,523.5 | 1,770.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,524.0 | 1,770.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,255.0 | 882.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,264.0 | 1,666.0 | 2.56× faster |
| round.decimals | 1,024 elements | 1,852.8 | 723.9 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 417.3 | 162.9 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.8 | 159.5 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 408.8 | 159.5 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.8 | 159.5 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,019.0 | 1,568.0 | 2.56× faster |
| add | 3 elements | 204.1 | 79.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,646.0 | 1,029.5 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,385.8 | 538.4 | 2.57× faster |
| multiply | 3 elements | 215.4 | 83.6 | 2.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 4,803.0 | 1,863.0 | 2.58× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,992.0 | 2,323.0 | 2.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,322.5 | 2,450.5 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,038.0 | 1,176.5 | 2.58× faster |
| frombuffer.writable | 1,024 elements | 189.6 | 73.3 | 2.59× faster |
| array equiv | 3 elements | 886.2 | 342.6 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,823.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 3,491.3 | 1,347.3 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,233.0 | 5,097.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,549.0 | 980.5 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,549.0 | 980.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,549.0 | 980.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 687.9 | 264.2 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 1,776.8 | 682.1 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,215.0 | 1,617.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,036.0 | 4,999.0 | 2.61× faster |
| column stack | 3 elements | 1,048.3 | 401.9 | 2.61× faster |
| operator.left shift | 3 elements | 268.8 | 103.0 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,606.0 | 1,764.5 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,343.0 | 1,279.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,332.0 | 1,274.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,332.0 | 1,274.0 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 5,972.1 | 2,283.1 | 2.62× faster |
| Array method: prod | 3 elements | 391.6 | 149.7 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,782.0 | 4,116.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,058.0 | 784.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,058.0 | 784.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,058.0 | 784.0 | 2.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 418.7 | 159.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,292.0 | 3,920.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,058.5 | 784.0 | 2.63× faster |
| arctan2 | 1,024 elements | 7,225.5 | 2,746.4 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.0 | 1,078.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,938.0 | 4,901.0 | 2.64× faster |
| around.decimals | 3 elements | 1,459.2 | 552.7 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,704.0 | 3,675.5 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,235.0 | 1,225.0 | 2.64× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,025.9 | 767.1 | 2.64× faster |
| round.decimals | 3 elements | 1,364.9 | 516.8 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,627.0 | 1,372.0 | 2.64× faster |
| Output reuse: less | 8 × 3, float64 | 408.8 | 154.6 | 2.64× faster |
| array equiv | 1,024 elements | 1,098.6 | 415.4 | 2.64× faster |
| full | 1,024 elements | 614.9 | 232.4 | 2.65× faster |
| sin out | 512 elements | 1,901.5 | 715.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,036.0 | 4,901.0 | 2.66× faster |
| Arguments: tobytes order | 512 × 3, float64 | 822.5 | 309.1 | 2.66× faster |
| Output reuse: cos | 512 × 3, float64 | 5,478.6 | 2,058.8 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,352.0 | 882.0 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.8 | 472.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,147.0 | 1,180.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,147.0 | 1,180.0 | 2.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,967.0 | 737.5 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,967.0 | 737.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,489.0 | 2,058.0 | 2.67× faster |
| subtract | 3 elements | 223.8 | 83.8 | 2.67× faster |
| copysign | 3 elements | 254.3 | 95.2 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,711.2 | 639.2 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 668.0 | 249.3 | 2.68× faster |
| unravel index | 3 elements | 461.3 | 172.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,848.9 | 688.4 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,322.5 | 2,353.0 | 2.69× faster |
| cos | 1,024 elements | 3,973.7 | 1,478.2 | 2.69× faster |
| diag | 32 elements | 849.3 | 315.7 | 2.69× faster |
| integer operator.positive | 3 elements, int64 | 209.9 | 78.0 | 2.69× faster |
| reshape | 1,024 elements | 469.8 | 174.5 | 2.69× faster |
| nonzero | 3 elements | 364.5 | 135.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,647.0 | 980.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 980.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,293.0 | 1,960.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,646.5 | 980.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,646.5 | 980.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,655.0 | 983.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,647.0 | 980.0 | 2.70× faster |
| array equal | 1,024 elements | 939.0 | 347.6 | 2.70× faster |
| diagonal | 1 × 3 | 458.3 | 169.6 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 727.8 | 269.2 | 2.70× faster |
| unravel index | 1,024 elements | 1,721.0 | 636.3 | 2.70× faster |
| 2D vector negation | pre-existing rows | 223.2 | 82.5 | 2.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,849.5 | 683.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,742.0 | 4,705.0 | 2.71× faster |
| frombuffer | 3 elements | 189.1 | 69.8 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,869.0 | 689.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,862.0 | 686.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,862.0 | 686.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,862.0 | 686.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,862.0 | 686.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,862.0 | 686.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,862.0 | 686.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,863.0 | 686.0 | 2.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,869.0 | 688.0 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,082.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,082.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,941.0 | 1,078.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,583.3 | 580.3 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,315.1 | 3,040.9 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,563.7 | 570.4 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,066.8 | 388.8 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,235.0 | 1,177.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,773.5 | 1,372.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,695.5 | 980.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,246.0 | 1,180.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,157.0 | 784.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,193.0 | 797.0 | 2.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,848.9 | 668.7 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 827.5 | 299.1 | 2.77× faster |
| frombuffer | 1,024 elements | 193.6 | 69.8 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,937.3 | 698.3 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,450.5 | 882.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,390.0 | 3,724.5 | 2.79× faster |
| sinh | 1,024 elements | 5,802.4 | 2,077.6 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,489.0 | 1,961.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,744.0 | 980.0 | 2.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 448.7 | 159.5 | 2.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.7 | 159.5 | 2.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 448.7 | 159.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,725.0 | 1,323.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,038.5 | 1,078.5 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,696.9 | 957.1 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,038.0 | 1,078.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,038.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,038.5 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,038.5 | 1,078.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,077.0 | 2,156.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,039.0 | 1,078.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,039.0 | 1,078.0 | 2.82× faster |
| sin | 1,024 elements | 3,803.7 | 1,342.8 | 2.83× faster |
| diagonal | 32 × 32 | 482.2 | 170.1 | 2.83× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 877.4 | 309.1 | 2.84× faster |
| Arguments: take clip | 8 × 3, float64 | 707.8 | 249.3 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,639.0 | 1,279.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,960.0 | 686.5 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,960.0 | 686.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,960.0 | 686.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,960.0 | 686.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,960.0 | 686.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,960.0 | 686.0 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 16,435.8 | 5,747.8 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,087.5 | 1,078.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,087.5 | 1,078.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,087.5 | 1,078.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,175.0 | 2,156.0 | 2.86× faster |
| full like | 1,024 elements | 738.1 | 257.3 | 2.87× faster |
| eye | 32 × 32 | 857.3 | 298.7 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,254.0 | 784.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,254.0 | 784.0 | 2.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 458.6 | 159.5 | 2.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,569.3 | 1,241.3 | 2.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 458.7 | 159.5 | 2.88× faster |
| 2D vector subtraction | pre-existing rows | 228.2 | 79.3 | 2.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,528.5 | 1,225.5 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,548.0 | 882.5 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,548.0 | 882.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,549.0 | 882.0 | 2.89× faster |
| random.randint | 1,024 elements | 7,776.4 | 2,688.4 | 2.89× faster |
| minimum | 3 elements | 320.8 | 110.7 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,685.0 | 1,960.5 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,685.0 | 1,960.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,685.0 | 1,960.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,852.0 | 983.0 | 2.90× faster |
| vstack | 3 elements | 1,171.4 | 403.4 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.0 | 2,059.0 | 2.90× faster |
| trace | 32 × 32 | 672.2 | 231.4 | 2.90× faster |
| 3D vector addition | pre-existing rows | 245.0 | 84.3 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,147.0 | 1,082.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,136.0 | 1,078.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,136.0 | 1,078.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,136.0 | 1,078.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,136.0 | 1,078.0 | 2.91× faster |
| 2D vector addition | pre-existing rows | 244.8 | 84.1 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,430.0 | 1,176.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,430.0 | 1,176.0 | 2.92× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,834.5 | 628.1 | 2.92× faster |
| trace | 1 × 3 | 664.3 | 227.4 | 2.92× faster |
| transpose | 1 × 3 | 313.2 | 107.2 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,725.0 | 1,274.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,725.0 | 1,274.0 | 2.92× faster |
| diag | 3 elements | 682.7 | 233.4 | 2.93× faster |
| Array method: min | 3 elements | 349.3 | 119.2 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 234.5 | 80.0 | 2.93× faster |
| normalize | 1,024 elements | 1,624.3 | 554.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,542.0 | 523.6 | 2.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,891.5 | 980.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,783.0 | 1,960.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,077.0 | 2,059.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,371.5 | 2,156.0 | 2.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,008.0 | 4,735.8 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,773.5 | 1,274.0 | 2.96× faster |
| divmod | 3 elements | 497.6 | 167.9 | 2.96× faster |
| Array method: sum | 1,024 elements | 460.1 | 155.2 | 2.96× faster |
| ones | 1,024 elements | 696.3 | 234.7 | 2.97× faster |
| array equal | 3 elements | 728.1 | 245.4 | 2.97× faster |
| random.rand | 3 elements | 357.2 | 119.7 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 18,783.5 | 6,294.0 | 2.98× faster |
| intp | scalar 3 | 187.5 | 62.8 | 2.99× faster |
| int64 | scalar 1,024 | 186.5 | 62.3 | 2.99× faster |
| argmax | 1,024 elements | 969.0 | 323.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,940.0 | 980.5 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,720.0 | 1,574.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 538.4 | 179.5 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.1 | 882.5 | 3.00× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,136.6 | 378.9 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,226.3 | 408.8 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,940.0 | 980.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,940.0 | 980.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,233.0 | 4,411.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 807.6 | 269.2 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,528.5 | 1,176.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,528.5 | 1,176.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,469.0 | 2,156.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,655.5 | 885.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,352.5 | 784.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,117.0 | 1,372.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,529.0 | 1,176.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,235.0 | 1,078.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,720.5 | 1,573.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,941.0 | 980.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,941.0 | 980.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,941.0 | 980.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,941.0 | 980.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,065.0 | 688.0 | 3.00× faster |
| squeeze | 1 × 3 | 212.9 | 70.8 | 3.01× faster |
| arange | 1,024 elements | 533.9 | 177.5 | 3.01× faster |
| integer pow | 1,024 elements, int64 | 1,300.2 | 430.9 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,489.0 | 1,813.5 | 3.03× faster |
| logical xor | 1,024 elements | 808.8 | 266.7 | 3.03× faster |
| integer mod | 1,024 elements, int64 | 1,448.2 | 477.4 | 3.03× faster |
| intp | scalar 1,024 | 189.0 | 62.3 | 3.03× faster |
| eye | 2 × 2 | 659.3 | 216.9 | 3.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 727.8 | 239.3 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 344.8 | 113.3 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,283.5 | 1,078.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,917.7 | 629.4 | 3.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,325.2 | 434.8 | 3.05× faster |
| int64 | scalar 3 | 190.0 | 62.3 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,584.9 | 519.6 | 3.05× faster |
| Arguments: interp period | 512 elements | 8,155.6 | 2,672.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,685.0 | 1,862.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,685.0 | 1,862.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,563.7 | 511.4 | 3.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 245.6 | 80.2 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,401.5 | 784.0 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,509.0 | 1,470.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,881.0 | 1,911.5 | 3.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 245.0 | 79.6 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,626.0 | 1,176.0 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,091.6 | 354.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,627.0 | 1,176.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,627.0 | 1,176.0 | 3.08× faster |
| outer | 1,024 elements | 6,061.2 | 1,963.4 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,333.0 | 1,078.5 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,333.0 | 1,078.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,038.0 | 980.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,077.0 | 1,960.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.0 | 980.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,783.0 | 1,863.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,783.0 | 1,863.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,938.0 | 4,165.5 | 3.11× faster |
| stack | 1,024 elements | 1,639.7 | 527.8 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,489.0 | 1,765.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,489.0 | 1,764.0 | 3.11× faster |
| positive | 1,024 elements | 540.9 | 173.4 | 3.12× faster |
| Output reuse: round | 512 × 3, float64 | 827.6 | 264.3 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,832.0 | 1,862.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,138.9 | 363.6 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,645.0 | 4,019.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,475.5 | 468.6 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,175.0 | 1,960.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,175.0 | 1,960.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,175.0 | 1,960.0 | 3.15× faster |
| Array protocol: iter | 3 int64 elements | 400.2 | 126.9 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,724.0 | 1,176.0 | 3.17× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,834.5 | 578.3 | 3.17× faster |
| all | 1,024 elements | 1,186.6 | 374.0 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,448.0 | 3,921.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,361.5 | 1,372.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,430.0 | 1,078.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,430.0 | 1,078.0 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,715.9 | 1,480.6 | 3.19× faster |
| broadcast arrays | 1,024 elements | 800.9 | 250.8 | 3.19× faster |
| matmul | 3 elements | 410.2 | 128.2 | 3.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,352.5 | 735.0 | 3.20× faster |
| Output reuse: sin | 512 × 3, float64 | 5,872.4 | 1,824.5 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,852.0 | 885.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,843.0 | 882.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,843.0 | 882.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,007.5 | 3,725.0 | 3.22× faster |
| isneginf | 1,024 elements | 975.5 | 301.7 | 3.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,455.6 | 448.7 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,822.5 | 1,177.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,823.0 | 1,176.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,823.0 | 1,176.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.2 | 388.8 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,440.0 | 1,667.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,529.0 | 1,078.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,529.0 | 1,078.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 15,641.6 | 4,775.6 | 3.28× faster |
| Output reuse: std | 512 × 3, float64 | 13,763.8 | 4,187.4 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 2,783.1 | 845.8 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,488.0 | 1,667.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,054.8 | 1,535.4 | 3.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,814.5 | 550.7 | 3.29× faster |
| around.decimals | 1,024 elements | 2,533.3 | 768.3 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,235.0 | 981.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,234.0 | 980.5 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 757.8 | 229.3 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 807.6 | 244.3 | 3.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,215.0 | 1,274.0 | 3.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,056.8 | 319.1 | 3.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 762.7 | 229.3 | 3.33× faster |
| sort | 3 elements, non-monotonic | 501.7 | 150.6 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,881.0 | 1,764.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,921.0 | 1,176.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,941.0 | 882.0 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.3 | 526.2 | 3.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 917.3 | 274.2 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,283.5 | 980.0 | 3.35× faster |
| ix  | 1,024 elements | 1,412.8 | 421.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,622.5 | 1,377.0 | 3.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,646.7 | 490.1 | 3.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,829.5 | 4,705.0 | 3.36× faster |
| broadcast shapes | 3 elements | 807.4 | 239.9 | 3.37× faster |
| cumprod | 1,024 elements | 3,766.2 | 1,116.5 | 3.37× faster |
| diff | 1,024 elements | 1,501.6 | 444.3 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,313.0 | 1,274.0 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,404.7 | 414.5 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,428.8 | 421.5 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,332.5 | 980.5 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,332.5 | 980.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,343.0 | 983.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,333.0 | 980.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 747.8 | 219.4 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,763.8 | 4,037.9 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,675.5 | 1,078.0 | 3.41× faster |
| integer power | 1,024 elements, int64 | 1,409.6 | 413.1 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 937.2 | 274.2 | 3.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,738.9 | 4,018.0 | 3.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 887.3 | 259.3 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,360.0 | 689.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,720.5 | 1,377.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,360.5 | 688.5 | 3.43× faster |
| Array method: any | 1,024 elements | 751.3 | 219.0 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 354.7 | 103.3 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 463.9 | 134.9 | 3.44× faster |
| Arguments: searchsorted right | 8 elements | 653.0 | 189.4 | 3.45× faster |
| flip | 3 elements | 336.6 | 97.2 | 3.46× faster |
| deg2rad | 1,024 elements | 994.6 | 287.2 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,534.2 | 442.6 | 3.47× faster |
| frombuffer.offset | 3 elements | 356.7 | 102.8 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 727.8 | 209.4 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,560.3 | 448.7 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.6 | 501.6 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,431.0 | 980.5 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 697.9 | 199.4 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 697.9 | 199.4 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,430.0 | 980.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,430.0 | 980.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,431.0 | 980.0 | 3.50× faster |
| squared distance | 1,024 elements | 1,092.9 | 312.1 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,553.8 | 442.6 | 3.51× faster |
| flip | 1,024 elements | 342.1 | 97.2 | 3.52× faster |
| nonzero | 1,024 elements | 1,975.9 | 561.0 | 3.52× faster |
| log10 | 1,024 elements | 4,912.2 | 1,394.4 | 3.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,523.6 | 431.2 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,212.0 | 1,475.0 | 3.53× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,485.8 | 5,513.5 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,509.0 | 1,274.0 | 3.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,485.6 | 1,819.6 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,814.6 | 508.5 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,451.0 | 686.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 460.1 | 128.7 | 3.57× faster |
| flatnonzero | 3 elements | 678.7 | 189.5 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,215.0 | 1,176.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,215.0 | 1,176.0 | 3.58× faster |
| rollaxis | 1 × 3 | 443.8 | 123.7 | 3.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,485.0 | 413.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,528.0 | 980.0 | 3.60× faster |
| matmul | 1,024 elements | 753.0 | 209.0 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 413.2 | 114.6 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,607.0 | 1,274.0 | 3.62× faster |
| rollaxis | 16 × 64 | 443.8 | 122.7 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 473.0 | 130.5 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,003.4 | 276.5 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 464.8 | 128.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 471.3 | 129.5 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,015.0 | 1,377.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 476.7 | 130.5 | 3.65× faster |
| stack | 3 elements | 1,231.8 | 337.0 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 20,430.7 | 5,579.7 | 3.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,156.0 | 588.5 | 3.66× faster |
| Output reuse: radians | 512 × 3, float64 | 1,465.6 | 398.8 | 3.68× faster |
| fromiter | 1,024 elements | 12,857.8 | 3,497.6 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 477.1 | 129.7 | 3.68× faster |
| vecdot | 3 elements | 352.1 | 95.7 | 3.68× faster |
| diff | 3 elements | 1,280.2 | 347.1 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 469.3 | 126.9 | 3.70× faster |
| flatnonzero | 1,024 elements | 2,276.6 | 615.4 | 3.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 478.4 | 129.2 | 3.70× faster |
| linspace: retstep=True | 512 samples | 2,586.4 | 698.2 | 3.70× faster |
| identity | 32 × 32 | 1,190.9 | 320.7 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,548.0 | 686.0 | 3.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,038.0 | 2,156.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,048.6 | 816.3 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 698.2 | 186.8 | 3.74× faster |
| ix  | 3 elements | 1,432.1 | 382.9 | 3.74× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,469.6 | 927.2 | 3.74× faster |
| moveaxis | 16 × 64 | 1,813.8 | 484.7 | 3.74× faster |
| radians | 1,024 elements | 997.6 | 266.3 | 3.75× faster |
| fliplr | 1,024 elements | 295.7 | 78.8 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,809.5 | 481.9 | 3.75× faster |
| moveaxis | 1 × 3 | 1,860.7 | 494.7 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 488.7 | 129.8 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,333.0 | 883.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 488.6 | 129.4 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 493.4 | 130.6 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,333.0 | 882.0 | 3.78× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,313.1 | 1,934.2 | 3.78× faster |
| ones like | 1,024 elements | 901.7 | 238.4 | 3.78× faster |
| where | 1,024 elements | 991.0 | 262.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 493.6 | 130.3 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,087.8 | 1,076.8 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 484.6 | 127.6 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 6,933.5 | 1,819.5 | 3.81× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,101.7 | 289.1 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,096.0 | 2,647.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,096.0 | 2,646.0 | 3.82× faster |
| fliplr | 3 elements | 279.8 | 73.3 | 3.82× faster |
| where | 3 elements | 457.1 | 119.4 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,381.5 | 883.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,381.5 | 882.0 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,167.6 | 1,086.7 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 496.6 | 129.1 | 3.85× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,288.3 | 334.4 | 3.85× faster |
| broadcast shapes | 1,024 elements | 775.0 | 201.0 | 3.86× faster |
| linspace: dtype=int64 | 512 samples | 3,422.4 | 885.1 | 3.87× faster |
| 3D vector addition | existing row, tuple as right operand | 406.4 | 105.0 | 3.87× faster |
| degrees | 1,024 elements | 994.3 | 256.2 | 3.88× faster |
| Array method: sum | 3 elements | 352.2 | 90.6 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,292.0 | 2,647.0 | 3.89× faster |
| Output reuse: mean | 512 × 3, float64 | 5,777.7 | 1,485.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,431.0 | 882.0 | 3.89× faster |
| broadcast arrays | 3 elements | 849.3 | 217.4 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,751.9 | 1,984.1 | 3.91× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,429.1 | 2,157.0 | 3.91× faster |
| rad2deg | 1,024 elements | 996.5 | 254.5 | 3.92× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,384.9 | 3,414.7 | 3.92× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,998.0 | 2,548.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,390.0 | 2,647.0 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 352.2 | 89.2 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,514.5 | 383.5 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 414.3 | 104.8 | 3.95× faster |
| Arguments: fromiter count | 512 Python integers | 6,929.2 | 1,744.8 | 3.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,191.5 | 299.1 | 3.98× faster |
| hstack | 1,024 elements | 1,255.3 | 315.0 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 417.0 | 104.6 | 3.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,353.0 | 589.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,529.0 | 883.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 384.2 | 96.1 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,196.4 | 299.1 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,921.0 | 980.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,921.0 | 980.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,529.0 | 882.0 | 4.00× faster |
| integer divide | 3 elements, int64 | 466.7 | 116.5 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 389.3 | 96.9 | 4.02× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 382.3 | 95.0 | 4.02× faster |
| take | 3 elements | 626.4 | 155.6 | 4.03× faster |
| 2D vector addition | existing row, tuple as left operand | 396.5 | 98.4 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 400.8 | 98.5 | 4.07× faster |
| ravel multi index | 3 elements | 564.5 | 138.6 | 4.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,390.0 | 2,548.5 | 4.08× faster |
| integer true divide | 3 elements, int64 | 480.0 | 117.7 | 4.08× faster |
| Array method: all | 3 elements | 561.7 | 137.7 | 4.08× faster |
| identity | 2 × 2 | 953.5 | 232.4 | 4.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,093.7 | 508.5 | 4.12× faster |
| meshgrid | two 32-element vectors | 7,349.3 | 1,781.9 | 4.12× faster |
| Output reuse: round | 8 × 3, float64 | 658.0 | 159.5 | 4.13× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,920.0 | 2,156.0 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 389.4 | 94.1 | 4.14× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,465.3 | 354.0 | 4.14× faster |
| mod | 1,024 elements | 4,870.3 | 1,174.2 | 4.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,569.3 | 857.5 | 4.16× faster |
| isposinf | 1,024 elements | 1,254.2 | 301.2 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 737.6 | 177.1 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 403.8 | 96.8 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 698.2 | 167.2 | 4.18× faster |
| zeros like: dtype=float | 8 elements | 698.2 | 167.2 | 4.18× faster |
| remainder | 1,024 elements | 4,859.7 | 1,156.6 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 375.0 | 89.0 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 397.5 | 94.1 | 4.22× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,217.4 | 997.0 | 4.23× faster |
| unique: return index | 512 elements | 7,228.3 | 1,701.3 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 399.1 | 93.8 | 4.25× faster |
| interp | 1,024 elements | 2,914.4 | 683.4 | 4.26× faster |
| clip | 1,024 elements | 1,379.8 | 322.6 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,940.0 | 686.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 412.1 | 96.0 | 4.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,286.2 | 299.1 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,610.2 | 1,535.4 | 4.31× faster |
| repeat | 3 elements | 572.0 | 132.7 | 4.31× faster |
| repeat | 1,024 elements | 1,645.2 | 381.5 | 4.31× faster |
| 3D vector dot product | pre-existing rows | 319.9 | 73.7 | 4.34× faster |
| integer operator.true divide | 3 elements, int64 | 517.3 | 119.0 | 4.35× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,544.0 | 354.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 395.7 | 90.7 | 4.36× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,410.0 | 2,156.0 | 4.36× faster |
| 2D vector dot product | pre-existing rows | 318.2 | 72.9 | 4.36× faster |
| cumsum | 1,024 elements | 3,770.7 | 863.7 | 4.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,404.5 | 550.7 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,431.0 | 784.5 | 4.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,937.4 | 442.5 | 4.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,136.6 | 259.3 | 4.38× faster |
| Output reuse: amax | 512 × 3, float64 | 7,567.3 | 1,724.9 | 4.39× faster |
| Output reuse: var | 512 × 3, float64 | 13,160.6 | 2,991.0 | 4.40× faster |
| around | 1,024 elements | 767.8 | 174.1 | 4.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,233.5 | 1,863.0 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,455.7 | 329.0 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,439.0 | 550.7 | 4.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,444.7 | 777.7 | 4.43× faster |
| broadcast to | 3 elements | 1,459.2 | 328.6 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 12,936.3 | 2,911.3 | 4.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,666.9 | 373.7 | 4.46× faster |
| full like | 3 elements | 525.1 | 117.7 | 4.46× faster |
| bincount | 1,024 elements | 1,245.8 | 278.8 | 4.47× faster |
| distance | 1,024 elements | 1,526.2 | 340.8 | 4.48× faster |
| operator.matmul | 3 elements | 447.3 | 99.7 | 4.49× faster |
| ptp | 1,024 elements | 1,354.0 | 301.7 | 4.49× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 885.1 | 196.7 | 4.50× faster |
| expand dims | 1,024 elements | 1,097.6 | 243.9 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,688.7 | 6,131.7 | 4.52× faster |
| round | 1,024 elements | 787.9 | 174.4 | 4.52× faster |
| zeros like: dtype=int | 512 elements | 845.7 | 186.9 | 4.52× faster |
| zeros like: dtype=float | 512 elements | 845.7 | 186.9 | 4.52× faster |
| vecdot | 1,024 elements | 720.1 | 158.6 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,801.0 | 2,156.5 | 4.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,900.4 | 1,076.8 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 308.7 | 67.8 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,019.0 | 882.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,019.0 | 882.0 | 4.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,575.3 | 343.9 | 4.58× faster |
| dot | 1,024 elements | 669.1 | 145.8 | 4.59× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 2,157.0 | 4.59× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,175.5 | 2,866.5 | 4.60× faster |
| full | 3 elements | 411.9 | 89.3 | 4.61× faster |
| expand dims | 3 elements | 1,056.7 | 227.9 | 4.64× faster |
| dot | 3 elements | 310.9 | 66.7 | 4.66× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,019.9 | 1,076.7 | 4.66× faster |
| array split | 3 elements | 3,474.4 | 741.1 | 4.69× faster |
| interp.unordered | 3 elements | 470.4 | 100.3 | 4.69× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,442.9 | 5,846.6 | 4.69× faster |
| array split | 1,024 elements | 4,047.0 | 860.3 | 4.70× faster |
| Output reuse: take | 512 × 3, float64 | 1,809.6 | 383.9 | 4.71× faster |
| array | 1,024 elements | 17,032.0 | 3,599.1 | 4.73× faster |
| broadcast to | 1,024 elements | 1,498.6 | 316.2 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,060.3 | 432.7 | 4.76× faster |
| interp | 3 elements | 473.4 | 99.3 | 4.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,621.2 | 967.1 | 4.78× faster |
| operator.matmul | 1,024 elements | 873.2 | 182.5 | 4.78× faster |
| split | 3 elements | 3,887.4 | 811.9 | 4.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 867.4 | 179.4 | 4.84× faster |
| argwhere | 1,024 elements | 3,058.8 | 629.9 | 4.86× faster |
| squared length | 1,024 elements | 697.8 | 143.6 | 4.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,676.0 | 962.1 | 4.86× faster |
| inner | 3 elements | 417.9 | 85.8 | 4.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 877.4 | 179.5 | 4.89× faster |
| split | 1,024 elements | 4,478.3 | 915.6 | 4.89× faster |
| meshgrid | two 3-element vectors | 7,285.5 | 1,486.6 | 4.90× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,366.9 | 887.3 | 4.92× faster |
| inner | 1,024 elements | 753.5 | 153.1 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.8 | 472.0 | 4.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,947.2 | 393.4 | 4.95× faster |
| prod | 1,024 elements | 1,871.1 | 377.5 | 4.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,635.1 | 329.0 | 4.97× faster |
| Array method: mean | 1,024 elements | 1,361.4 | 273.9 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,430.5 | 686.0 | 5.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,274.4 | 5,025.3 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.4 | 299.1 | 5.05× faster |
| Output reuse: take | 8 × 3, float64 | 957.2 | 189.4 | 5.05× faster |
| Output reuse: prod | 512 × 3, float64 | 4,242.3 | 837.5 | 5.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.7 | 219.4 | 5.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 767.7 | 149.5 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,545.3 | 299.1 | 5.17× faster |
| Array method: any | 3 elements | 1,130.4 | 218.0 | 5.19× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,667.0 | 1,475.6 | 5.20× faster |
| determinant | 32 × 32 | 5,236.6 | 1,006.5 | 5.20× faster |
| linalg.det | 32 × 32 | 5,257.4 | 1,008.9 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 924.5 | 177.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,977.5 | 4,966.4 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 887.4 | 169.5 | 5.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,614.2 | 688.0 | 5.25× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,365.9 | 259.2 | 5.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,156.5 | 219.4 | 5.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,370.0 | 2,156.0 | 5.27× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.7 | 897.3 | 5.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,773.3 | 521.2 | 5.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,273.0 | 1,176.0 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,266.8 | 422.9 | 5.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,096.7 | 204.3 | 5.37× faster |
| std | 1,024 elements | 5,255.8 | 978.9 | 5.37× faster |
| ceil | 3 elements | 448.9 | 83.2 | 5.40× faster |
| 3D vector squared length | pre-existing rows | 348.3 | 64.4 | 5.41× faster |
| amax | 1,024 elements | 876.5 | 161.8 | 5.42× faster |
| 2D vector squared length | pre-existing rows | 344.1 | 63.5 | 5.42× faster |
| amin | 1,024 elements | 945.2 | 174.1 | 5.43× faster |
| squared length | 3 elements | 352.5 | 64.8 | 5.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,627.1 | 478.6 | 5.49× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,223.3 | 403.8 | 5.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,979.0 | 1,078.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,979.0 | 1,078.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,979.0 | 1,078.0 | 5.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,322.0 | 1,127.5 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,077.0 | 1,078.5 | 5.63× faster |
| Output reuse: amax | 8 × 3, float64 | 1,236.3 | 219.3 | 5.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,465.6 | 259.2 | 5.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,591.2 | 807.6 | 5.68× faster |
| Output reuse: all | 8 × 3, float64 | 1,136.6 | 199.4 | 5.70× faster |
| Arguments: unique options | 512 elements | 13,963.2 | 2,442.6 | 5.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,655.1 | 289.1 | 5.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,146.6 | 199.4 | 5.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,096.7 | 189.4 | 5.79× faster |
| Output reuse: amin | 8 × 3, float64 | 1,216.4 | 209.4 | 5.81× faster |
| diagflat | 32 elements | 2,325.9 | 399.0 | 5.83× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,301.2 | 393.3 | 5.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,734.0 | 980.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,200.9 | 2,419.2 | 5.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 937.2 | 159.6 | 5.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.1 | 403.2 | 5.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,783.0 | 980.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,371.0 | 1,078.0 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,266.8 | 383.5 | 5.91× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,488.0 | 1,764.0 | 5.95× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,111.3 | 186.9 | 5.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,693.6 | 1,460.4 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,487.1 | 1,416.2 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,469.0 | 1,078.5 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,511.6 | 1,416.2 | 6.01× faster |
| argmin | 1,024 elements | 959.5 | 158.6 | 6.05× faster |
| hstack | 3 elements | 829.5 | 135.9 | 6.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,910.4 | 963.8 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,729.9 | 1,096.7 | 6.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 927.2 | 149.6 | 6.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,783.0 | 931.5 | 6.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,101.5 | 177.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,489.0 | 882.0 | 6.22× faster |
| isclose | 1,024 elements | 9,273.8 | 1,488.6 | 6.23× faster |
| ones | 3 elements | 507.7 | 81.4 | 6.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,175.0 | 980.0 | 6.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,762.0 | 1,863.0 | 6.31× faster |
| Output reuse: amin | 512 × 3, float64 | 7,756.7 | 1,226.3 | 6.33× faster |
| argmin | 3 elements | 662.3 | 104.2 | 6.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,634.5 | 1,666.0 | 6.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,547.5 | 1,176.0 | 6.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,276.2 | 977.1 | 6.42× faster |
| unique: return index | 8 elements | 2,360.3 | 363.9 | 6.49× faster |
| ravel multi index | 1,024 elements | 3,518.3 | 541.6 | 6.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,194.0 | 1,568.5 | 6.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 14,702.5 | 2,255.0 | 6.52× faster |
| zeros like | 1,024 elements | 819.7 | 125.3 | 6.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,783.0 | 882.0 | 6.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,525.4 | 229.3 | 6.65× faster |
| random.uniform | 3 elements | 946.4 | 142.2 | 6.66× faster |
| sum | 1,024 elements | 1,128.8 | 169.6 | 6.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,881.0 | 882.0 | 6.67× faster |
| argmax | 3 elements | 707.7 | 105.7 | 6.70× faster |
| linspace: dtype=float64 | 8 samples | 2,443.8 | 363.9 | 6.72× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 22,884.7 | 3,402.7 | 6.73× faster |
| linspace: dtype=int64 | 8 samples | 2,788.0 | 413.0 | 6.75× faster |
| around | 3 elements | 676.5 | 99.3 | 6.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,169.8 | 171.6 | 6.82× faster |
| linspace: dtype=bool | 8 samples | 2,625.8 | 383.5 | 6.85× faster |
| searchsorted | 3 elements | 650.3 | 94.8 | 6.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,391.0 | 784.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,077.0 | 882.5 | 6.89× faster |
| ones like | 3 elements | 674.2 | 97.2 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,126.0 | 882.5 | 6.94× faster |
| diagflat | 3 elements | 2,136.9 | 307.7 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,126.0 | 882.0 | 6.95× faster |
| round | 3 elements | 617.3 | 88.2 | 7.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,861.0 | 980.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,489.0 | 784.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,489.0 | 784.0 | 7.00× faster |
| linspace | 1,024 elements | 2,781.1 | 394.7 | 7.05× faster |
| isneginf | 3 elements | 719.6 | 101.7 | 7.08× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,555.3 | 219.3 | 7.09× faster |
| linspace: endpoint=False | 8 samples | 2,094.8 | 295.0 | 7.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,587.0 | 784.0 | 7.13× faster |
| argsort | 3 elements, non-monotonic | 775.2 | 108.7 | 7.13× faster |
| zeros like | 3 elements | 603.2 | 84.2 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,262.0 | 314.7 | 7.19× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,536.4 | 2,004.0 | 7.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,793.0 | 383.5 | 7.28× faster |
| ptp | 3 elements | 1,188.4 | 160.1 | 7.42× faster |
| allclose | 1,024 elements | 10,421.8 | 1,393.4 | 7.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,575.3 | 209.4 | 7.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,687.5 | 885.0 | 7.56× faster |
| interp.unordered | 1,024 elements | 35,283.0 | 4,652.5 | 7.58× faster |
| tile | 1,024 elements | 2,069.6 | 272.3 | 7.60× faster |
| 2D vector squared distance | pre-existing rows | 515.8 | 67.7 | 7.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,979.0 | 784.0 | 7.63× faster |
| Arguments: interp period | 8 elements | 4,865.5 | 633.1 | 7.69× faster |
| 3D vector squared distance | pre-existing rows | 522.2 | 67.9 | 7.69× faster |
| any | 3 elements | 1,063.2 | 136.6 | 7.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,378.2 | 2,871.6 | 7.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,983.0 | 2,930.7 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 22,884.7 | 2,911.0 | 7.86× faster |
| Array method: mean | 3 elements | 1,725.1 | 219.0 | 7.88× faster |
| cumsum | 3 elements | 942.0 | 118.2 | 7.97× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,356.0 | 169.5 | 8.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,273.0 | 784.0 | 8.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,971.8 | 245.8 | 8.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,047.8 | 130.4 | 8.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,479.6 | 2,911.0 | 8.07× faster |
| prod | 3 elements | 867.7 | 107.2 | 8.09× faster |
| nansum | 1,024 elements, finite/NaN | 3,802.6 | 468.3 | 8.12× faster |
| cumprod | 3 elements | 875.1 | 107.7 | 8.13× faster |
| squared distance | 3 elements | 555.3 | 68.0 | 8.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,635.1 | 199.4 | 8.20× faster |
| outer | 3 elements | 1,086.2 | 132.2 | 8.22× faster |
| amin | 3 elements | 796.8 | 96.2 | 8.28× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,585.3 | 189.4 | 8.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,986.5 | 236.0 | 8.42× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,426.0 | 167.2 | 8.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,694.2 | 2,891.3 | 8.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,383.3 | 1,327.6 | 8.57× faster |
| any | 1,024 elements | 1,169.0 | 135.2 | 8.65× faster |
| Output reuse: mean | 8 × 3, float64 | 2,004.0 | 229.3 | 8.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,795.6 | 2,911.0 | 8.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,746.4 | 2,896.2 | 8.89× faster |
| sum | 3 elements | 888.2 | 99.8 | 8.90× faster |
| interp.periodic | 3 elements | 7,281.0 | 809.2 | 9.00× faster |
| indices | 2 × 2 | 1,463.2 | 160.6 | 9.11× faster |
| 3D vector length (norm) | pre-existing rows | 628.6 | 68.7 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,207.4 | 458.6 | 9.17× faster |
| 2D vector distance | pre-existing rows | 887.6 | 96.2 | 9.23× faster |
| mean | 1,024 elements | 1,711.5 | 184.5 | 9.28× faster |
| linalg.norm | 3 elements | 674.4 | 72.6 | 9.29× faster |
| fabs | 1,024 elements | 1,808.8 | 194.5 | 9.30× faster |
| clip | 3 elements | 1,305.2 | 140.2 | 9.31× faster |
| isposinf | 3 elements | 954.0 | 101.7 | 9.38× faster |
| 3D vector distance | pre-existing rows | 931.8 | 98.8 | 9.43× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,691.5 | 177.1 | 9.55× faster |
| 2D vector length (norm) | pre-existing rows | 689.0 | 71.9 | 9.58× faster |
| cross | 1,024 × 3 | 14,861.3 | 1,526.2 | 9.74× faster |
| distance | 3 elements | 943.0 | 96.8 | 9.74× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,642.1 | 264.2 | 10.00× faster |
| roll | 1,024 elements | 4,013.0 | 401.0 | 10.01× faster |
| all | 3 elements | 1,053.1 | 102.3 | 10.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,110.3 | 678.5 | 10.48× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,659.7 | 1,585.4 | 10.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,382.8 | 219.3 | 10.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,886.0 | 1,421.8 | 11.17× faster |
| nansum | 3 elements, finite/NaN | 2,097.5 | 187.5 | 11.19× faster |
| Output reuse: std | 8 × 3, float64 | 4,700.9 | 408.8 | 11.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,370.4 | 895.0 | 11.59× faster |
| Output reuse: var | 8 × 3, float64 | 4,456.7 | 383.9 | 11.61× faster |
| Output reuse: all | 512 × 3, float64 | 5,049.9 | 428.7 | 11.78× faster |
| mean | 3 elements | 1,568.4 | 131.7 | 11.91× faster |
| amax | 3 elements | 1,092.8 | 91.6 | 11.93× faster |
| 3D vector normalization | pre-existing rows | 1,015.0 | 83.9 | 12.10× faster |
| 2D vector normalization | pre-existing rows | 1,012.7 | 82.3 | 12.30× faster |
| random.randint | 3 elements | 2,306.8 | 187.1 | 12.33× faster |
| normalize | 3 elements | 1,048.3 | 84.9 | 12.35× faster |
| determinant | 3 × 3 | 1,296.0 | 103.7 | 12.50× faster |
| linalg.det | 3 × 3 | 1,347.4 | 105.5 | 12.77× faster |
| linspace | 3 elements | 2,177.2 | 169.5 | 12.84× faster |
| unique: return counts | 8 elements | 4,297.6 | 334.3 | 12.86× faster |
| roll | 3 elements | 3,746.2 | 291.2 | 12.86× faster |
| Arguments: unique equal nan | 8 elements | 4,247.2 | 329.0 | 12.91× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,870.5 | 4,278.0 | 13.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,631.1 | 339.0 | 13.66× faster |
| Array protocol: contains | 3 int64 elements | 890.4 | 64.0 | 13.91× faster |
| argwhere | 3 elements | 1,401.6 | 100.3 | 13.97× faster |
| Arguments: var correction | 8 × 3, float64 | 4,566.3 | 324.0 | 14.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,697.2 | 472.1 | 14.19× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,363.7 | 2,134.1 | 14.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,600.2 | 458.7 | 14.39× faster |
| nanmin | 3 elements, finite/NaN | 1,466.2 | 101.2 | 14.49× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,213.0 | 1,991.5 | 14.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,731.7 | 1,750.5 | 14.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,012.0 | 1,760.3 | 14.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,875.5 | 329.0 | 14.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,926.5 | 1,789.8 | 15.04× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,479.0 | 496.7 | 15.06× faster |
| nanmax | 3 elements, finite/NaN | 1,435.3 | 95.2 | 15.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,624.8 | 1,809.6 | 15.27× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,688.8 | 1,794.8 | 15.43× faster |
| Arguments: unique options | 8 elements | 7,387.9 | 478.6 | 15.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,790.7 | 309.1 | 15.50× faster |
| Arguments: std correction | 8 × 3, float64 | 4,810.5 | 309.1 | 15.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,536.5 | 289.1 | 15.69× faster |
| tile | 3 elements | 1,799.3 | 113.7 | 15.82× faster |
| sum method: out | 512 × 4 × 3, float64 | 21,586.5 | 1,357.1 | 15.91× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,451.4 | 1,588.3 | 16.02× faster |
| tan | 1,024 elements | 5,915.2 | 354.0 | 16.71× faster |
| unique | 1,024 elements | 6,951.3 | 385.7 | 18.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,299.0 | 1,332.6 | 18.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,097.4 | 1,317.8 | 19.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,965.2 | 707.9 | 21.14× faster |
| std | 3 elements | 4,479.3 | 191.5 | 23.39× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,779.7 | 548.4 | 30.60× faster |
| unique: axis=0, return counts | 512 × 2 | 130,743.4 | 4,233.7 | 30.88× faster |
| unique | 3 elements | 5,416.0 | 173.4 | 31.23× faster |
| unique: axis=0, return index | 8 × 2 | 13,463.3 | 422.9 | 31.84× faster |
| isclose | 3 elements | 7,490.5 | 231.4 | 32.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,699.6 | 658.9 | 32.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 128,894.5 | 3,781.4 | 34.09× faster |
| unique: axis=0, return counts | 8 × 2 | 15,213.8 | 432.7 | 35.16× faster |
| unique: axis=0, return index | 512 × 2 | 127,807.8 | 3,245.3 | 39.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,526.3 | 4,287.2 | 41.18× faster |
| allclose | 3 elements | 8,580.6 | 142.6 | 60.17× faster |
| 3D vector cross product | pre-existing rows | 9,272.7 | 86.6 | 107.08× faster |
| cross | 3 elements | 9,990.7 | 87.8 | 113.79× faster |
| Array protocol: repr | 3 int64 elements | 10,936.3 | 95.7 | 114.28× faster |
| coplanar | 4 points | 11,821.2 | 45.4 | 260.38× faster |
| coplanar | 1,024 points | 626,033.7 | 861.8 | 726.43× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
2D layout, reduction, masked-output, reflected-operator, assignment,
and CAD-style cases use 20 single-call benchmark rounds. The 2D
finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment
New option cases use 20 rounds of 10 calls, with inputs and output buffers
prepared outside timing; labels identify the options being exercised.
Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.
Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture
preparation is outside timing. fromiter includes a fresh iterator per call.
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
The added integer operator and function cases are marked `int64`; the original
`add`, `subtract`, and `multiply` cases use float64 inputs. Existing
bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
