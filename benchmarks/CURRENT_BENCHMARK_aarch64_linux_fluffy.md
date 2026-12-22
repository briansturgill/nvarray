# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-21 23:21 MST on **fluffy**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2889/2905**
Output reuse at or above 2.0× NumPy: **724/854**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.76× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 8,286.0 | 33,273.7 | 4.02× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 692.6 | 853.9 | 1.23× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 403.3 | 473.2 | 1.17× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 747.3 | 877.0 | 1.17× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,801.5 | 15,706.0 | 1.14× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 72.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,608.2 | 12,085.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 72.5 | 1.03× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 8,162.0 | 8,383.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.5 | 55.6 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 68.5 | 69.7 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,700.0 | 9,800.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.0 | 54.5 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 68.2 | 68.8 | 1.01× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,108.2 | 6,087.2 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 11,115.7 | 11,028.2 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,600.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,773.0 | 9,650.2 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,050.0 | 10,900.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,850.0 | 12,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,550.0 | 1.02× faster |
| minimum | 35,937 × 1, float64 | 9,475.2 | 9,288.0 | 1.02× faster |
| sinh | 1,024 elements | 6,509.5 | 6,356.5 | 1.02× faster |
| arcsin | 1,024 elements | 4,149.2 | 4,050.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,486.0 | 7,287.7 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| sin out **Below 2.0×** | 512 elements | 2,240.0 | 2,175.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,538.0 | 6,342.2 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,705.2 | 11,348.7 | 1.03× faster |
| arcsinh | 1,024 elements | 7,212.5 | 6,981.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,467.5 | 6,258.2 | 1.03× faster |
| arctan2 | 1,024 elements | 8,520.2 | 8,237.4 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 28,257.5 | 27,285.5 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,213.7 | 5,034.2 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 6,112.5 | 5,893.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,541.2 | 5,341.0 | 1.04× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,842.0 | 1,772.8 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,944.8 | 87,481.5 | 1.04× faster |
| log1p | 1,024 elements | 5,027.2 | 4,832.7 | 1.04× faster |
| Array method: tolist | 3 elements | 138.3 | 132.7 | 1.04× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,793.5 | 27,588.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,281.5 | 70,814.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,422.0 | 15,633.0 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,475.0 | 9,018.0 | 1.05× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,866.5 | 7,449.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,250.0 | 1.06× faster |
| arctan | 1,024 elements | 3,504.2 | 3,308.2 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,819.2 | 5,488.2 | 1.06× faster |
| expm1 | 1,024 elements | 3,901.0 | 3,677.5 | 1.06× faster |
| arange: integer step | 10,000 elements | 3,425.5 | 3,226.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,300.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 97.6 | 91.9 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 9,300.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,875.8 | 11,076.9 | 1.07× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,875.5 | 1,743.0 | 1.08× faster |
| arccos | 1,024 elements | 4,477.5 | 4,153.5 | 1.08× faster |
| sin | 1,024 elements | 4,194.5 | 3,889.1 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 231.0 | 214.1 | 1.08× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,192.8 | 2,027.7 | 1.08× faster |
| log10 | 1,024 elements | 5,549.7 | 5,120.5 | 1.08× faster |
| tan | 1,024 elements | 4,588.7 | 4,206.2 | 1.09× faster |
| cos | 1,024 elements | 4,452.0 | 4,072.3 | 1.09× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,896.5 | 1,733.5 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,917.5 | 67,536.3 | 1.09× faster |
| Array method: reshape | 1,024 elements | 178.5 | 162.4 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 10,900.0 | 1.10× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,919.8 | 1,734.7 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| pow | 1,024 elements | 6,957.1 | 6,247.8 | 1.11× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,635.3 | 1,468.2 | 1.11× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,504.0 | 7,634.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 117.5 | 104.5 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 117.5 | 104.5 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 899.9 | 799.9 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,905.0 | 2,570.0 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,931.0 | 1,704.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.3 | 200.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 185.0 | 162.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,694.3 | 53,251.8 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| power | 1,024 elements | 6,935.1 | 6,067.1 | 1.14× faster |
| Array method: transpose | 3 elements | 189.5 | 164.7 | 1.15× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,136.5 | 1,851.0 | 1.15× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 7,062.5 | 6,103.0 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,456.0 | 8,921.0 | 1.17× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 7,376.0 | 6,287.5 | 1.17× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,995.5 | 2,537.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.9 | 1,060.1 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 281.6 | 235.8 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.2 | 123.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,271.0 | 4,387.5 | 1.20× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 371.8 | 307.0 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| log2 | 1,024 elements | 3,654.2 | 3,007.0 | 1.22× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 415.5 | 341.7 | 1.22× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 416.5 | 342.0 | 1.22× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 348.8 | 283.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,104.0 | 1,697.0 | 1.24× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,269.7 | 4,222.5 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 3 elements | 121.3 | 96.4 | 1.26× faster |
| exp | 1,024 elements | 3,284.2 | 2,605.3 | 1.26× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 446.7 | 350.8 | 1.27× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 323.2 | 253.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 121.6 | 95.1 | 1.28× faster |
| Array method: reshape | 3 elements | 176.3 | 137.6 | 1.28× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 437.8 | 341.0 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| log | 1,024 elements | 3,766.7 | 2,898.2 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 485,756.5 | 373,544.5 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 134.0 | 103.0 | 1.30× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 407.0 | 311.2 | 1.31× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 445.0 | 339.5 | 1.31× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 334.8 | 255.2 | 1.31× faster |
| empty | 1,024 elements | 152.7 | 116.3 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 481,242.8 | 364,982.3 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 489,238.9 | 370,594.8 | 1.32× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 334.7 | 253.5 | 1.32× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 291.3 | 220.0 | 1.32× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 440.8 | 332.0 | 1.33× faster |
| empty | 3 elements | 124.8 | 93.7 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,350.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,442.6 | 1,081.4 | 1.33× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 304.2 | 227.0 | 1.34× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 312.0 | 232.8 | 1.34× faster |
| arange: integer step | 576 elements | 538.0 | 400.2 | 1.34× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,756.0 | 8,732.7 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 733.5 | 541.7 | 1.35× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,623.7 | 3,392.7 | 1.36× faster |
| nvarray | 3 elements | 129.0 | 94.6 | 1.36× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 430.7 | 314.5 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 425.5 | 309.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 487,893.0 | 354,022.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,209.5 | 859.5 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.0 | 203.0 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 633.6 | 441.2 | 1.44× faster |
| zeros | 3 elements | 130.0 | 89.3 | 1.46× faster |
| zeros | 1,024 elements | 249.0 | 168.3 | 1.48× faster |
| arange: bool | 1 elements | 208.5 | 140.8 | 1.48× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 334.2 | 224.2 | 1.49× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 172,615.3 | 115,247.8 | 1.50× faster |
| float64 | scalar 3 | 123.2 | 82.2 | 1.50× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 279.3 | 186.3 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,850.5 | 1,888.0 | 1.51× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,941.0 | 5,909.8 | 1.51× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,934.0 | 112,020.3 | 1.52× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,051.3 | 2,005.7 | 1.52× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 294.0 | 193.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.3 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| arange: bool | 2 elements | 211.0 | 137.0 | 1.54× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,940.6 | 5,784.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,869.9 | 1,208.2 | 1.55× faster |
| nvarray | 1,024 elements | 246.3 | 158.4 | 1.56× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 171,008.3 | 109,762.5 | 1.56× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,803.5 | 109,288.3 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| arange: integer step float dtype | 576 elements | 513.7 | 325.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,772.2 | 1,120.3 | 1.58× faster |
| sqrt out **Below 2.0×** | 512 elements | 475.0 | 300.0 | 1.58× faster |
| logical and: int64 / float scalar first | 10,000 elements | 8,550.2 | 5,393.5 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 311.5 | 195.5 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 284.7 | 178.3 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 291.8 | 182.5 | 1.60× faster |
| arcsinh | 3 elements | 255.3 | 159.2 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,650.0 | 1.61× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.2 | 207.0 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 288.5 | 175.5 | 1.64× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,915.2 | 1,760.5 | 1.66× faster |
| sinh | 3 elements | 252.2 | 152.2 | 1.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 688.7 | 415.2 | 1.66× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 312.8 | 188.2 | 1.66× faster |
| arctan2 | 3 elements | 259.7 | 156.1 | 1.66× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,263.2 | 1,360.0 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| iterable | 1,024 elements | 114.2 | 68.5 | 1.67× faster |
| log10 | 3 elements | 252.5 | 151.2 | 1.67× faster |
| log1p | 3 elements | 255.3 | 152.7 | 1.67× faster |
| iterable | 3 elements | 114.0 | 68.0 | 1.68× faster |
| arcsin | 3 elements | 258.5 | 153.8 | 1.68× faster |
| sin out **Below 2.0×** | 8 elements | 320.0 | 190.0 | 1.68× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,072.3 | 5,379.3 | 1.69× faster |
| Array method: flatten | 3 elements | 174.6 | 103.4 | 1.69× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 267,141.9 | 158,043.0 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.5 | 191.0 | 1.69× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,777.8 | 4,001.0 | 1.69× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,398.5 | 112,302.5 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.0 | 181.7 | 1.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 244,560.5 | 143,650.0 | 1.70× faster |
| expm1 | 3 elements | 243.5 | 143.0 | 1.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,035.5 | 4,113.2 | 1.71× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,573.8 | 112,523.7 | 1.71× faster |
| arctan | 3 elements | 254.3 | 148.5 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,694.8 | 2,154.0 | 1.72× faster |
| deg2rad | 3 elements | 217.7 | 126.8 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,898.0 | 4,015.5 | 1.72× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.0 | 205.2 | 1.72× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,156.7 | 4,153.0 | 1.72× faster |
| exp | 3 elements | 250.0 | 145.0 | 1.72× faster |
| Array method: copy | 3 elements | 171.0 | 98.9 | 1.73× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.5 | 194.5 | 1.73× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,559.5 | 111,096.8 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 950.8 | 548.0 | 1.73× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 448,249.8 | 258,090.7 | 1.74× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,553.0 | 1,469.3 | 1.74× faster |
| logical and: int64 / float scalar | 10,000 elements | 8,364.2 | 4,802.0 | 1.74× faster |
| cos | 3 elements | 222.9 | 127.9 | 1.74× faster |
| log | 3 elements | 254.0 | 145.5 | 1.75× faster |
| sin | 3 elements | 230.9 | 132.1 | 1.75× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 347.0 | 198.0 | 1.75× faster |
| radians | 3 elements | 215.9 | 123.1 | 1.75× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,105.5 | 1,199.5 | 1.76× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 8,290.2 | 4,719.7 | 1.76× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,035.0 | 1,157.7 | 1.76× faster |
| log2 | 3 elements | 243.7 | 138.2 | 1.76× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 247,932.8 | 140,515.0 | 1.76× faster |
| tan | 3 elements | 218.9 | 124.1 | 1.76× faster |
| Column-major output: less | 16 × 8, float64, transposed | 359.3 | 203.0 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,662.2 | 109,146.7 | 1.77× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 8,275.7 | 4,663.2 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 958.6 | 539.8 | 1.78× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 190.7 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Array method: copy | 1,024 elements | 347.1 | 195.1 | 1.78× faster |
| degrees | 3 elements | 215.0 | 120.8 | 1.78× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,709.7 | 2,083.3 | 1.78× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,343.5 | 1,871.5 | 1.79× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,219.9 | 5,147.7 | 1.79× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.0 | 201.5 | 1.79× faster |
| Array method: flatten | 1,024 elements | 348.0 | 194.1 | 1.79× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 363.7 | 202.8 | 1.79× faster |
| arccos | 3 elements | 231.4 | 128.8 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Column-major output: square | 16 × 8, float64, transposed | 322.2 | 179.0 | 1.80× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,099.5 | 22,796.5 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 664.8 | 368.8 | 1.80× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 253,655.7 | 140,684.5 | 1.80× faster |
| Column-major output: add | 16 × 8, float64, transposed | 368.7 | 204.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.0 | 230.0 | 1.80× faster |
| mean: empty rows | 576 elements | 5,011.0 | 2,776.7 | 1.80× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 370.7 | 204.0 | 1.82× faster |
| integer floor divide | 3 elements, int64 | 239.8 | 131.7 | 1.82× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 437,300.8 | 240,125.5 | 1.82× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,955.0 | 1,073.3 | 1.82× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 367.3 | 201.5 | 1.82× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 41,552.5 | 22,771.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,647.6 | 902.7 | 1.83× faster |
| divide | 1,024 elements | 491.1 | 268.6 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,612.9 | 881.2 | 1.83× faster |
| integer operator.power | 3 elements, int64 | 263.7 | 143.9 | 1.83× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,848.5 | 2,095.0 | 1.84× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,531.2 | 3,553.0 | 1.84× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.8 | 177.8 | 1.84× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 435,077.5 | 236,666.3 | 1.84× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,204.3 | 1,196.7 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 354.3 | 192.3 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 309.3 | 167.7 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 512.7 | 277.8 | 1.85× faster |
| rad2deg | 3 elements | 221.1 | 119.8 | 1.85× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 378.0 | 204.7 | 1.85× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.7 | 195.8 | 1.85× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 357.0 | 192.8 | 1.85× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 351.0 | 189.5 | 1.85× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,024.0 | 1,632.0 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,275.0 | 1,767.3 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 659.8 | 355.5 | 1.86× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 446,256.8 | 240,428.0 | 1.86× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.2 | 200.5 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,689.8 | 909.4 | 1.86× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 362.5 | 195.0 | 1.86× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,864.7 | 2,077.5 | 1.86× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.5 | 176.5 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 360.2 | 193.5 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,105.7 | 1,667.2 | 1.86× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,033.5 | 2,163.7 | 1.86× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,995.0 | 2,141.3 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 356.2 | 190.7 | 1.87× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 195,133.0 | 104,115.5 | 1.87× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 324.7 | 173.3 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 362.5 | 193.3 | 1.88× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 196,574.2 | 104,777.2 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,650.0 | 1.88× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 330.8 | 176.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 716.8 | 381.2 | 1.88× faster |
| Column-major output: add | 16 × 8, int64, transposed | 379.5 | 201.8 | 1.88× faster |
| true divide | 1,024 elements | 508.4 | 270.1 | 1.88× faster |
| bitwise or | 1,024 elements | 506.5 | 269.2 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 413.2 | 219.5 | 1.88× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 531.2 | 282.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 670.7 | 354.7 | 1.89× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,256.2 | 4,892.6 | 1.89× faster |
| concatenate | 1,024 elements | 753.7 | 397.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 192.5 | 101.5 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 547.5 | 288.5 | 1.90× faster |
| integer multiply | 1,024 elements, int64 | 639.7 | 336.7 | 1.90× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 341.7 | 179.7 | 1.90× faster |
| integer mod | 3 elements, int64 | 247.7 | 130.3 | 1.90× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,855.6 | 3,073.6 | 1.91× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,630.0 | 3,478.7 | 1.91× faster |
| concatenate | 3 elements | 400.3 | 209.7 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 350.8 | 183.7 | 1.91× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 339.0 | 177.5 | 1.91× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,214.2 | 1,158.5 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 346.5 | 181.3 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,703.1 | 890.6 | 1.91× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 641.0 | 334.8 | 1.91× faster |
| logical and | 3 elements | 246.7 | 128.7 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,886.7 | 5,155.9 | 1.92× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,097.5 | 3,178.2 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,339.4 | 4,868.0 | 1.92× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 514.0 | 267.5 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,800.0 | 8,200.0 | 1.93× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.2 | 176.5 | 1.93× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,327.0 | 1,724.5 | 1.93× faster |
| arange: float stop | 576 elements | 519.2 | 269.0 | 1.93× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,837.2 | 3,010.2 | 1.94× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 390.8 | 201.5 | 1.94× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,676.0 | 1,895.0 | 1.94× faster |
| add | 1,024 elements | 470.3 | 242.4 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,734.4 | 4,500.4 | 1.94× faster |
| frombuffer.writable | 1,024 elements | 199.5 | 102.8 | 1.94× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 234,823.2 | 120,853.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 512.0 | 263.5 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.8 | 175.2 | 1.94× faster |
| integer remainder | 3 elements, int64 | 242.4 | 124.6 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,525.4 | 4,884.8 | 1.95× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,021.7 | 4,623.4 | 1.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 701.6 | 359.4 | 1.95× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 230,070.5 | 117,823.8 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 716.4 | 366.8 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 344.3 | 176.2 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,943.0 | 3,551.0 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,816.0 | 4,507.4 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,963.3 | 1,003.5 | 1.96× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 393.2 | 201.0 | 1.96× faster |
| fmax | 1,024 elements | 488.8 | 249.8 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 517.4 | 264.4 | 1.96× faster |
| bitwise and | 1,024 elements | 502.3 | 256.4 | 1.96× faster |
| integer operator.multiply | 1,024 elements, int64 | 667.9 | 340.9 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 481.5 | 245.5 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 860.0 | 438.0 | 1.96× faster |
| less | 1,024 elements | 437.1 | 222.4 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 308.8 | 157.0 | 1.97× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 415.5 | 211.3 | 1.97× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,226.2 | 1,639.5 | 1.97× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 818.7 | 416.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| isnan | 1,024 elements | 390.0 | 198.0 | 1.97× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 788.3 | 400.0 | 1.97× faster |
| arange: fractional step | 576 elements | 544.0 | 276.0 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 650.8 | 329.7 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 8,000.0 | 1.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 682.0 | 345.3 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 243.5 | 123.2 | 1.98× faster |
| integer maximum | 1,024 elements, int64 | 480.8 | 243.1 | 1.98× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,933.0 | 102,099.5 | 1.98× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 383.5 | 193.8 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 415.2 | 209.3 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 383.8 | 193.3 | 1.99× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 414.2 | 208.5 | 1.99× faster |
| integer minimum | 1,024 elements, int64 | 477.5 | 240.1 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 693.7 | 348.4 | 1.99× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,957.0 | 4,497.8 | 1.99× faster |
| isinf | 1,024 elements | 389.0 | 195.2 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 730.5 | 366.4 | 1.99× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,036.0 | 3,027.7 | 1.99× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 523.3 | 262.2 | 2.00× faster |
| arange: descending float | 576 elements | 544.7 | 273.0 | 2.00× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 575.4 | 288.3 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 530.0 | 265.5 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 404.5 | 202.6 | 2.00× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 578.9 | 289.8 | 2.00× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,670.3 | 1,836.2 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 696.5 | 348.4 | 2.00× faster |
| fmin | 1,024 elements | 483.3 | 241.7 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 881.0 | 440.5 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 750.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| empty like | 3 elements | 218.0 | 109.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,864.5 | 6,430.0 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.8 | 197.8 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 237,913.5 | 118,764.7 | 2.00× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,873.7 | 2,931.9 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 216.5 | 108.0 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 236,852.7 | 118,079.6 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 690.6 | 344.1 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 355.2 | 177.0 | 2.01× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 340.2 | 169.5 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 506.0 | 252.0 | 2.01× faster |
| Array method: astype | 3 elements | 231.5 | 115.3 | 2.01× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 344.3 | 171.3 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 593.0 | 294.9 | 2.01× faster |
| array | 3 elements | 217.1 | 107.9 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 491.2 | 243.7 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,011.7 | 997.7 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 717.6 | 355.5 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 685.1 | 339.1 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 481.0 | 238.0 | 2.02× faster |
| multiply | 1,024 elements | 479.5 | 237.2 | 2.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 8,830.9 | 4,368.0 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 895.8 | 443.0 | 2.02× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,877.8 | 2,906.8 | 2.02× faster |
| square | 1,024 elements | 446.5 | 220.8 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 719.1 | 355.5 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 364.3 | 180.0 | 2.02× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,055.5 | 3,480.8 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 538.3 | 265.5 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 425.7 | 210.0 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 498.8 | 246.0 | 2.03× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,838.3 | 2,879.1 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 446.9 | 220.0 | 2.03× faster |
| less equal | 1,024 elements | 429.9 | 211.6 | 2.03× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 344.8 | 169.5 | 2.03× faster |
| integer less | 1,024 elements, int64 | 428.0 | 210.4 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 513.7 | 252.0 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 810.9 | 397.7 | 2.04× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,765.5 | 6,256.5 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 245.0 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.1 | 1,146.1 | 2.04× faster |
| Output reuse: divmod | 8 × 3, float64 | 761.0 | 372.8 | 2.04× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 364.0 | 178.3 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,534.7 | 751.5 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 696.1 | 340.6 | 2.04× faster |
| power | 3 elements | 263.5 | 128.9 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 657.4 | 321.5 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,347.7 | 1,146.1 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 666.0 | 325.0 | 2.05× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,756.8 | 2,807.7 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 423.0 | 206.2 | 2.05× faster |
| minimum | 1,024 elements | 482.7 | 235.3 | 2.05× faster |
| isfinite | 3 elements | 256.0 | 124.8 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 476.3 | 232.0 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 353.8 | 172.3 | 2.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 9,300.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 470.0 | 228.5 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,200.0 | 2.06× faster |
| isnan | 3 elements | 246.0 | 119.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,650.0 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 386.7 | 187.5 | 2.06× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 506.5 | 245.5 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.0 | 195.3 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 653.1 | 316.4 | 2.06× faster |
| equal | 1,024 elements | 440.2 | 213.2 | 2.06× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 431.0 | 208.8 | 2.06× faster |
| trunc | 1,024 elements | 422.7 | 204.7 | 2.06× faster |
| signbit | 3 elements | 244.7 | 118.5 | 2.07× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,696.8 | 7,598.2 | 2.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 600.0 | 2.07× faster |
| operator.xor | 1,024 elements | 525.7 | 254.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,450.0 | 2.07× faster |
| invert | 3 elements | 216.8 | 104.7 | 2.07× faster |
| sign | 1,024 elements | 734.2 | 354.6 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 509.5 | 246.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 825.4 | 398.4 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 702.7 | 339.1 | 2.07× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,356.5 | 1,137.0 | 2.07× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 399.0 | 192.5 | 2.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.5 | 216.3 | 2.07× faster |
| maximum | 3 elements | 246.7 | 118.8 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 265.0 | 127.6 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 528.3 | 254.3 | 2.08× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,039.7 | 7,717.2 | 2.08× faster |
| isinf | 3 elements | 244.7 | 117.8 | 2.08× faster |
| bitwise invert | 3 elements | 218.3 | 105.0 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 459.7 | 221.1 | 2.08× faster |
| Output reuse: divide | 512 × 3, float64 | 636.5 | 306.0 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 646.9 | 310.9 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,865.2 | 4,259.8 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.5 | 125.0 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 445.5 | 213.7 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,980.9 | 949.6 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 712.5 | 341.4 | 2.09× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 397.7 | 190.5 | 2.09× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,493.3 | 3,107.8 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 662.9 | 317.2 | 2.09× faster |
| greater | 1,024 elements | 445.3 | 212.9 | 2.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,382.0 | 4,485.2 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,096.1 | 1,001.6 | 2.09× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 357.0 | 170.5 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 705.1 | 336.7 | 2.09× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 610,025.8 | 291,074.7 | 2.10× faster |
| integer negative | 3 elements, int64 | 217.0 | 103.5 | 2.10× faster |
| fmin.different | 1,024 elements | 457.2 | 218.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 560.5 | 267.2 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 544.5 | 259.5 | 2.10× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,729.9 | 7,494.2 | 2.10× faster |
| operator.divmod | 3 elements | 599.5 | 285.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,301.7 | 1,095.1 | 2.10× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 50,929.5 | 24,196.3 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,989.8 | 945.3 | 2.10× faster |
| square | 3 elements | 243.0 | 115.3 | 2.11× faster |
| greater equal | 1,024 elements | 459.0 | 217.7 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 734.8 | 348.4 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.6 | 296.1 | 2.11× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,841.8 | 7,508.5 | 2.11× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,186.5 | 1,035.5 | 2.11× faster |
| subtract | 1,024 elements | 492.1 | 232.9 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 709.8 | 335.9 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,009.8 | 950.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,333.2 | 1,102.3 | 2.12× faster |
| Array protocol: unpickle | 3 int64 elements | 2,519.1 | 1,190.0 | 2.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 340.0 | 2.12× faster |
| pow | 3 elements | 275.9 | 130.3 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 657.0 | 310.2 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 811.7 | 382.8 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 427.0 | 201.3 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 494.2 | 233.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 637.5 | 300.0 | 2.13× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,904.2 | 896.0 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.8 | 313.3 | 2.13× faster |
| integer divmod | 3 elements, int64 | 571.0 | 268.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 445.8 | 209.2 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,003.9 | 4,225.4 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 665.6 | 311.7 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,480.1 | 1,161.3 | 2.14× faster |
| isfinite | 1,024 elements | 382.5 | 179.0 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 827.2 | 386.7 | 2.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,114.4 | 4,260.5 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 285.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.3 | 1,097.3 | 2.15× faster |
| maximum | 1,024 elements | 486.9 | 226.9 | 2.15× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,702.3 | 4,052.3 | 2.15× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,616.1 | 3,998.1 | 2.16× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.7 | 159.0 | 2.16× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,591.0 | 4,449.2 | 2.16× faster |
| Output reuse: add | 1,024 elements, packed float64 | 418.7 | 194.3 | 2.16× faster |
| integer minimum | 3 elements, int64 | 250.1 | 115.9 | 2.16× faster |
| empty like | 1,024 elements | 242.3 | 112.2 | 2.16× faster |
| integer absolute | 3 elements, int64 | 224.0 | 103.8 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 707.0 | 327.3 | 2.16× faster |
| fromiter | 3 elements | 462.3 | 214.0 | 2.16× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,444.7 | 50,654.5 | 2.16× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,162.5 | 50,964.8 | 2.16× faster |
| signbit | 1,024 elements | 380.5 | 176.0 | 2.16× faster |
| isscalar | 1,024 elements | 560.5 | 259.2 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 353.1 | 163.3 | 2.16× faster |
| not equal | 1,024 elements | 482.9 | 223.3 | 2.16× faster |
| isscalar | 3 elements | 568.0 | 262.5 | 2.16× faster |
| Output reuse: fmin | 512 × 3, float64 | 814.8 | 376.5 | 2.16× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,833.2 | 1,770.2 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,485.5 | 2,069.4 | 2.17× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,760.0 | 811.7 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,900.0 | 2.17× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,034.3 | 937.5 | 2.17× faster |
| bitwise not | 3 elements | 217.6 | 100.3 | 2.17× faster |
| rint | 1,024 elements | 438.0 | 201.8 | 2.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 713.3 | 328.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 730.5 | 336.3 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 924.5 | 425.5 | 2.17× faster |
| integer equal | 1,024 elements, int64 | 455.3 | 209.4 | 2.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,051.0 | 1,862.2 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,366.8 | 1,087.5 | 2.18× faster |
| Array method: astype | 1,024 elements | 511.9 | 234.9 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 661.0 | 303.0 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 382.0 | 175.0 | 2.18× faster |
| negative | 1,024 elements | 427.0 | 195.6 | 2.18× faster |
| size | 3 elements | 208.2 | 95.2 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 698.8 | 319.5 | 2.19× faster |
| logical not | 3 elements | 222.4 | 101.7 | 2.19× faster |
| integer maximum | 3 elements, int64 | 242.6 | 110.9 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,553.5 | 1,167.2 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,081.6 | 950.8 | 2.19× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 341,071.0 | 155,764.0 | 2.19× faster |
| hypot | 3 elements | 267.1 | 121.9 | 2.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.4 | 205.8 | 2.19× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 551.1 | 251.2 | 2.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,981.8 | 1,814.7 | 2.19× faster |
| abs | 1,024 elements | 407.9 | 185.9 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.3 | 305.5 | 2.19× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,998.0 | 909.5 | 2.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,202.5 | 2,820.5 | 2.20× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,030.5 | 923.3 | 2.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,929.8 | 1,786.3 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| rint | 3 elements | 253.0 | 115.0 | 2.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,045.3 | 929.5 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 716.0 | 325.0 | 2.20× faster |
| absolute | 3 elements | 225.7 | 102.4 | 2.20× faster |
| integer operator.greater | 1,024 elements, int64 | 458.9 | 208.1 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 360.2 | 163.3 | 2.21× faster |
| right shift | 1,024 elements | 605.1 | 274.3 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 689.8 | 312.5 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 746.9 | 338.3 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,518.0 | 687.5 | 2.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 683.2 | 309.4 | 2.21× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 482.8 | 218.5 | 2.21× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,004.4 | 2,716.9 | 2.21× faster |
| size | 1,024 elements | 210.0 | 95.0 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.5 | 167.5 | 2.21× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,505.3 | 3,844.1 | 2.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 524.5 | 237.0 | 2.21× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,129.0 | 961.8 | 2.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.4 | 311.3 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.0 | 580.0 | 2.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 555.7 | 250.8 | 2.22× faster |
| minimum | 3 elements | 255.6 | 115.3 | 2.22× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,187.3 | 2,790.5 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,075.8 | 935.9 | 2.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 703.5 | 317.2 | 2.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,510.0 | 9,697.7 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 652.7 | 293.8 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 659.8 | 296.9 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 672.3 | 302.3 | 2.22× faster |
| floor | 1,024 elements | 409.7 | 184.2 | 2.22× faster |
| Output reuse: greater | 512 × 3, float64 | 555.7 | 249.8 | 2.23× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,630.8 | 7,019.8 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| Output reuse: less | 512 × 3, float64 | 529.5 | 237.5 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.2 | 299.2 | 2.23× faster |
| integer abs | 3 elements, int64 | 224.8 | 100.8 | 2.23× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,354.3 | 206,815.0 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.7 | 101.8 | 2.24× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 257.8 | 115.2 | 2.24× faster |
| negative | 3 elements | 219.6 | 98.2 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,095.3 | 936.7 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 590.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 668.8 | 298.8 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 239.5 | 107.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 715.2 | 319.5 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 659.4 | 294.5 | 2.24× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,075.0 | 926.5 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 668.8 | 298.4 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| ndim | 1,024 elements | 171.0 | 76.2 | 2.24× faster |
| ndim | 3 elements | 171.0 | 76.2 | 2.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,118.0 | 944.3 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,991.8 | 887.5 | 2.24× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,813.3 | 2,587.0 | 2.25× faster |
| 2D vector absolute value | pre-existing rows | 222.1 | 98.8 | 2.25× faster |
| left shift | 1,024 elements | 552.1 | 245.5 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.2 | 311.7 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 9,200.0 | 2.25× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 410.2 | 182.3 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.5 | 309.4 | 2.25× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 385,109.3 | 171,034.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 598.5 | 265.7 | 2.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 383.5 | 170.2 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 665.2 | 295.3 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 658.2 | 292.2 | 2.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 401.0 | 178.0 | 2.25× faster |
| integer operator.less | 1,024 elements, int64 | 462.2 | 205.0 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 549.0 | 243.2 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 294.5 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 295.3 | 2.26× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 262.5 | 116.3 | 2.26× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,903.3 | 3,941.9 | 2.26× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,653.9 | 3,830.9 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 753.1 | 333.2 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 296.9 | 2.26× faster |
| integer add | 1,024 elements, int64 | 516.2 | 228.3 | 2.26× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 234.7 | 103.8 | 2.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,470.0 | 1,090.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 246.5 | 2.27× faster |
| fabs | 3 elements | 242.5 | 107.0 | 2.27× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,738.8 | 5,619.3 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 753.9 | 332.0 | 2.27× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,649.8 | 2,927.3 | 2.27× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,335.8 | 1,468.0 | 2.27× faster |
| sign | 3 elements | 224.1 | 98.6 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 243.4 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 653.5 | 287.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 786.3 | 345.7 | 2.27× faster |
| absolute | 1,024 elements | 424.9 | 186.8 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,042.2 | 897.7 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,497.5 | 6,810.8 | 2.28× faster |
| trunc | 3 elements | 241.2 | 106.0 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 219.7 | 96.5 | 2.28× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 360.0 | 2.28× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 736.3 | 323.0 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.8 | 311.3 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,475.8 | 1,085.2 | 2.28× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,866.7 | 3,885.3 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 240.6 | 2.28× faster |
| abs | 3 elements | 232.1 | 101.7 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 694.1 | 303.9 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.0 | 96.8 | 2.28× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,432.0 | 2,814.3 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 4,900.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,134.4 | 933.6 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 707.4 | 309.4 | 2.29× faster |
| column stack | 1,024 elements | 1,835.5 | 802.5 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 627.3 | 274.2 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 482.2 | 210.7 | 2.29× faster |
| logical or | 1,024 elements | 781.9 | 341.5 | 2.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 497.1 | 217.1 | 2.29× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.5 | 791.5 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.8 | 293.7 | 2.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,319.5 | 1,446.5 | 2.29× faster |
| Array method: max | 1,024 elements | 497.5 | 216.8 | 2.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,101.7 | 1,786.0 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 640.0 | 2.30× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 822.0 | 357.5 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 114.5 | 2.30× faster |
| integer pow | 3 elements, int64 | 241.3 | 104.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 728.5 | 316.4 | 2.30× faster |
| operator.matmul | 1,024 elements | 1,105.0 | 479.7 | 2.30× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.5 | 259.2 | 2.30× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,918.2 | 6,472.8 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,850.0 | 4,700.0 | 2.31× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 527,351.8 | 228,321.0 | 2.31× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,991.6 | 3,889.3 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 227.2 | 98.2 | 2.31× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,460.0 | 2,791.2 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 648.0 | 279.7 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.7 | 249.2 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| logical and | 1,024 elements | 794.3 | 342.6 | 2.32× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,815.2 | 1,213.7 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,214.1 | 954.3 | 2.32× faster |
| logical xor | 3 elements | 254.2 | 109.5 | 2.32× faster |
| add | 3 elements | 241.8 | 104.2 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 241.8 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 388.7 | 167.2 | 2.32× faster |
| Arguments: fromiter count | 8 Python integers | 557.2 | 239.5 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,750.3 | 3,329.5 | 2.33× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,221.7 | 2,671.7 | 2.33× faster |
| positive | 3 elements | 228.1 | 97.9 | 2.33× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 300,078.0 | 128,737.2 | 2.33× faster |
| ceil | 1,024 elements | 419.6 | 180.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 632.4 | 271.1 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 774.6 | 332.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,578.0 | 2,819.1 | 2.33× faster |
| reshape | 1,024 elements | 529.2 | 226.7 | 2.33× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,343.5 | 2,716.7 | 2.33× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 980.0 | 2.34× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,843.7 | 1,644.8 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 567.2 | 242.6 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 553.5 | 236.3 | 2.34× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 960.5 | 410.0 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 712.1 | 303.9 | 2.34× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 297,491.0 | 126,721.7 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,084.0 | 887.5 | 2.35× faster |
| atleast 1d | 3 elements | 218.5 | 93.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 585.9 | 249.2 | 2.35× faster |
| operator.floordiv | 1,024 elements | 1,248.5 | 530.8 | 2.35× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,477.7 | 2,753.0 | 2.35× faster |
| sqrt | 3 elements | 223.4 | 94.9 | 2.35× faster |
| operator.floordiv | 3 elements | 286.4 | 121.7 | 2.35× faster |
| atleast 2d | 3 elements | 402.0 | 170.7 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.0 | 229.7 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.5 | 228.1 | 2.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,285.9 | 1,394.5 | 2.36× faster |
| logical or | 3 elements | 261.9 | 111.1 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 537.9 | 228.1 | 2.36× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,029.3 | 860.5 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 673.4 | 285.5 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 731.6 | 310.2 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 228.1 | 2.36× faster |
| atleast 2d | 1,024 elements | 378.7 | 160.5 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 245.3 | 2.36× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 500.0 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 236.7 | 100.3 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,400.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 696.5 | 294.5 | 2.36× faster |
| round.decimals | 3 elements | 1,570.8 | 663.7 | 2.37× faster |
| integer power | 3 elements, int64 | 249.8 | 105.5 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.0 | 243.8 | 2.37× faster |
| fmax | 3 elements | 275.3 | 116.3 | 2.37× faster |
| floor | 3 elements | 217.2 | 91.7 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 585.0 | 246.7 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 242.2 | 2.37× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,132.7 | 899.3 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 242.6 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 573.0 | 241.4 | 2.37× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,679.8 | 3,654.5 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 228.9 | 2.38× faster |
| operator.right shift | 1,024 elements | 614.2 | 258.1 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 637.9 | 268.0 | 2.38× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,689.0 | 1,549.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,198.4 | 922.7 | 2.38× faster |
| result type | 3 elements | 173.3 | 72.7 | 2.38× faster |
| arange | 3 elements | 311.8 | 130.8 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 540.6 | 226.6 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 548.4 | 229.7 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 647.5 | 271.0 | 2.39× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,765.0 | 1,994.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 715.2 | 299.2 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 228.1 | 2.39× faster |
| atleast 1d | 1,024 elements | 224.7 | 94.0 | 2.39× faster |
| Output reuse: signbit | 512 × 3, float64 | 361.7 | 151.2 | 2.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 431.8 | 180.2 | 2.40× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,779.4 | 3,663.7 | 2.40× faster |
| integer positive | 3 elements, int64 | 226.7 | 94.5 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,955.3 | 6,227.7 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 756.2 | 314.8 | 2.40× faster |
| Array method: min | 1,024 elements | 551.3 | 229.5 | 2.40× faster |
| integer operator.absolute | 3 elements, int64 | 236.3 | 98.3 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 711.3 | 295.7 | 2.41× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,384.7 | 3,068.5 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 684.4 | 284.4 | 2.41× faster |
| column stack | 3 elements | 1,180.0 | 490.2 | 2.41× faster |
| copysign | 3 elements | 260.0 | 108.0 | 2.41× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,070.4 | 2,105.7 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,053.2 | 437.3 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| fmin | 3 elements | 268.3 | 111.3 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.2 | 328.5 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,412.5 | 1,000.0 | 2.41× faster |
| 2D vector unary plus | pre-existing rows | 231.8 | 96.1 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.9 | 239.1 | 2.41× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,721.3 | 3,609.1 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 505.5 | 209.0 | 2.42× faster |
| divmod | 1,024 elements | 5,344.6 | 2,209.7 | 2.42× faster |
| bincount | 3 elements | 259.0 | 107.0 | 2.42× faster |
| result type | 1,024 elements | 173.8 | 71.8 | 2.42× faster |
| copysign | 1,024 elements | 826.5 | 341.2 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.2 | 253.9 | 2.42× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,338.5 | 2,202.7 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 638.3 | 263.3 | 2.42× faster |
| copy | 1,024 elements | 515.3 | 212.5 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 716.4 | 294.9 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 561.3 | 231.0 | 2.43× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,613.2 | 3,545.2 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,210.9 | 909.8 | 2.43× faster |
| frombuffer | 1,024 elements | 224.2 | 92.2 | 2.43× faster |
| divide | 3 elements | 237.9 | 97.8 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 242.5 | 99.7 | 2.43× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 516.3 | 212.0 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 2,095.2 | 859.5 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 802.3 | 328.9 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,330.2 | 1,363.4 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.9 | 239.8 | 2.44× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,828.6 | 3,610.6 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 224.6 | 2.45× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,678.4 | 2,730.2 | 2.45× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,990.0 | 813.5 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 235.2 | 96.1 | 2.45× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,009.8 | 3,681.9 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,900.0 | 2.45× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,502.0 | 2,655.7 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 539.5 | 220.3 | 2.45× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,528.5 | 2,666.2 | 2.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,115.0 | 455.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,220.7 | 3,761.2 | 2.45× faster |
| integer absolute | 1,024 elements, int64 | 472.9 | 192.9 | 2.45× faster |
| operator.left shift | 1,024 elements | 582.4 | 237.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 419.5 | 171.1 | 2.45× faster |
| ceil | 3 elements | 220.9 | 90.1 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,228.9 | 907.8 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 418.7 | 170.3 | 2.46× faster |
| frombuffer | 3 elements | 225.7 | 91.7 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.1 | 221.1 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,178.5 | 884.8 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 501.2 | 203.5 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 649.6 | 263.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,597.8 | 4,698.8 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 586.2 | 237.5 | 2.47× faster |
| diag | 32 elements | 1,019.5 | 412.7 | 2.47× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,726.0 | 1,504.5 | 2.48× faster |
| 3D vector negation | pre-existing rows | 236.8 | 95.5 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.2 | 222.3 | 2.48× faster |
| 2D vector negation | pre-existing rows | 235.6 | 94.8 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,239.3 | 2,108.0 | 2.49× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 499.8 | 201.0 | 2.49× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,246.1 | 2,108.5 | 2.49× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,708.5 | 5,509.0 | 2.49× faster |
| arange: descending float | 10,000 elements | 3,795.0 | 1,525.0 | 2.49× faster |
| around.decimals | 3 elements | 1,594.2 | 640.3 | 2.49× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,766.3 | 9,136.8 | 2.49× faster |
| integer positive | 1,024 elements, int64 | 476.8 | 191.3 | 2.49× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,599.5 | 4,650.8 | 2.49× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,287.0 | 1,317.2 | 2.50× faster |
| arange: integer step float dtype | 10,000 elements | 3,686.2 | 1,476.8 | 2.50× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 9,033.4 | 3,617.3 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,600.0 | 2.50× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,557.2 | 2,617.3 | 2.51× faster |
| operator.divmod | 1,024 elements | 1,980.8 | 790.4 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.7 | 217.6 | 2.51× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| integer divmod | 1,024 elements, int64 | 1,976.0 | 786.9 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.8 | 262.5 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,575.7 | 1,024.6 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 654.3 | 260.2 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 217.2 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 379.7 | 150.8 | 2.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 200.3 | 79.5 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,525.0 | 1,002.3 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,533.2 | 1,005.5 | 2.52× faster |
| unravel index | 3 elements | 549.8 | 218.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,762.9 | 698.4 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.0 | 951.6 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 217.6 | 2.52× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,736.5 | 3,461.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,273.0 | 900.4 | 2.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 400.0 | 2.53× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,964.3 | 48,686.0 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 622.3 | 246.1 | 2.53× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,301.8 | 42,823.5 | 2.53× faster |
| multiply | 3 elements | 243.7 | 96.3 | 2.53× faster |
| Array protocol: pickle | 3 int64 elements | 4,027.9 | 1,590.3 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,534.8 | 1,000.8 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.0 | 150.8 | 2.53× faster |
| unravel index | 1,024 elements | 1,859.5 | 733.8 | 2.53× faster |
| integer not equal | 3 elements, int64 | 241.0 | 95.1 | 2.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 5,175.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,120.0 | 1,230.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,321.1 | 914.8 | 2.54× faster |
| integer add | 3 elements, int64 | 241.8 | 95.3 | 2.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 803.3 | 315.8 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,342.6 | 920.3 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,607.7 | 6,914.4 | 2.55× faster |
| not equal | 3 elements | 247.6 | 97.2 | 2.55× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,644.3 | 2,606.8 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,555.1 | 1,002.3 | 2.55× faster |
| bitwise or | 3 elements | 242.9 | 95.3 | 2.55× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 124,070.8 | 48,660.5 | 2.55× faster |
| round.decimals | 1,024 elements | 2,193.0 | 860.0 | 2.55× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,149.7 | 843.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 236.8 | 92.8 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 426.9 | 167.2 | 2.55× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 936.0 | 366.5 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 663.7 | 259.8 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.0 | 232.0 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 216.4 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 486.5 | 190.1 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,319.9 | 906.3 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.4 | 927.7 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,350.4 | 918.0 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.3 | 217.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 684.8 | 267.2 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.1 | 229.7 | 2.56× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,629.2 | 75,108.7 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| integer floor divide | 1,024 elements, int64 | 1,285.5 | 500.5 | 2.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 809.5 | 315.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,850.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| floor divide | 3 elements | 263.0 | 102.2 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,466.4 | 1,347.7 | 2.57× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,068.7 | 804.0 | 2.57× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,518.0 | 42,160.8 | 2.57× faster |
| around.decimals | 1,024 elements | 2,204.3 | 856.0 | 2.58× faster |
| integer equal | 3 elements, int64 | 253.5 | 98.4 | 2.58× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,869.7 | 3,440.8 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,471.9 | 957.4 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 683.2 | 264.5 | 2.58× faster |
| bitwise not | 1,024 elements | 476.7 | 184.5 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| integer multiply | 3 elements, int64 | 244.1 | 94.4 | 2.59× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,146.7 | 1,988.5 | 2.59× faster |
| outer | 1,024 elements | 6,908.0 | 2,668.7 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.8 | 256.2 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 646.9 | 249.2 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 697.7 | 268.8 | 2.60× faster |
| nanmin | 1,024 elements, finite/NaN | 1,997.3 | 769.0 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.5 | 158.0 | 2.60× faster |
| subtract | 3 elements | 251.6 | 96.8 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 210.2 | 2.60× faster |
| reshape | 3 elements | 528.3 | 203.2 | 2.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.1 | 241.4 | 2.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.4 | 230.5 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 4,200.0 | 2.61× faster |
| Output reuse: square | 8 × 3, float64 | 221.0 | 84.7 | 2.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 423.7 | 162.5 | 2.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 221.8 | 85.0 | 2.61× faster |
| greater equal | 3 elements | 252.4 | 96.7 | 2.61× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,987.2 | 761.5 | 2.61× faster |
| mod | 3 elements | 252.0 | 96.5 | 2.61× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,997.2 | 765.0 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 7,205.0 | 2,755.0 | 2.62× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 525.5 | 200.7 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,200.0 | 2.62× faster |
| greater | 3 elements | 257.2 | 98.1 | 2.62× faster |
| equal | 3 elements | 251.8 | 96.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 594.5 | 226.6 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.5 | 221.1 | 2.63× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| less | 3 elements | 249.4 | 95.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,425.8 | 923.0 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 658.2 | 250.4 | 2.63× faster |
| invert | 1,024 elements | 491.5 | 186.9 | 2.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,226.8 | 466.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 724.0 | 275.0 | 2.63× faster |
| true divide | 3 elements | 249.1 | 94.6 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.1 | 219.5 | 2.63× faster |
| integer greater equal | 3 elements, int64 | 247.9 | 94.1 | 2.64× faster |
| integer greater | 3 elements, int64 | 249.1 | 94.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 183.2 | 69.5 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 594.5 | 225.4 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 210.9 | 2.64× faster |
| remainder | 3 elements | 254.0 | 96.2 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: sign | 8 × 3, float64 | 214.8 | 81.3 | 2.64× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,069.5 | 73,424.2 | 2.64× faster |
| bool | scalar 3 | 187.8 | 71.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 3,800.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,180.0 | 1,580.0 | 2.65× faster |
| bitwise and | 3 elements | 243.7 | 92.1 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 717.6 | 271.1 | 2.65× faster |
| diag | 3 elements | 803.8 | 303.5 | 2.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 107,884.3 | 40,734.8 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,300.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,764.8 | 665.6 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 3,600.0 | 2.65× faster |
| full | 1,024 elements | 789.0 | 297.3 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.6 | 217.2 | 2.65× faster |
| bool | scalar 1,024 | 189.0 | 71.0 | 2.66× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,187.5 | 1,196.5 | 2.66× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,798.8 | 5,928.5 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 966.0 | 362.5 | 2.66× faster |
| bitwise xor | 3 elements | 255.3 | 95.8 | 2.66× faster |
| bitwise invert | 1,024 elements | 496.1 | 186.1 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,600.0 | 2.67× faster |
| arange: fractional step | 10,000 elements | 3,804.5 | 1,424.8 | 2.67× faster |
| 2D vector addition | pre-existing rows | 266.0 | 99.5 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 590.6 | 220.7 | 2.68× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,920.0 | 5,195.0 | 2.68× faster |
| integer subtract | 3 elements, int64 | 244.4 | 91.2 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,422.7 | 903.2 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,559.4 | 953.5 | 2.68× faster |
| integer less equal | 3 elements, int64 | 250.4 | 93.3 | 2.68× faster |
| floor divide | 1,024 elements | 4,958.6 | 1,844.4 | 2.69× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,692.1 | 2,488.9 | 2.69× faster |
| integer operator.absolute | 1,024 elements, int64 | 508.0 | 188.8 | 2.69× faster |
| Array method: max | 3 elements | 358.0 | 133.1 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 507.0 | 188.3 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.1 | 953.9 | 2.69× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,281.5 | 72,109.2 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,323.0 | 862.1 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 409.7 | 151.8 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 599.2 | 221.9 | 2.70× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,343.8 | 1,608.3 | 2.70× faster |
| transpose | 16 × 64 | 323.5 | 119.8 | 2.70× faster |
| transpose | 1 × 3 | 321.5 | 119.0 | 2.70× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,419.5 | 70,392.2 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.9 | 225.8 | 2.71× faster |
| integer less | 3 elements, int64 | 253.3 | 93.6 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: invert | 512 × 3, int64 | 528.7 | 195.3 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,469.5 | 910.9 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,452.7 | 903.9 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.6 | 249.2 | 2.71× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,375.3 | 874.3 | 2.72× faster |
| Array method: all | 1,024 elements | 819.8 | 301.7 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.7 | 881.3 | 2.72× faster |
| nonzero | 3 elements | 431.2 | 158.5 | 2.72× faster |
| Output reuse: floor | 8 × 3, float64 | 217.0 | 79.8 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 678.1 | 249.2 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 2,700.0 | 2.72× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,885.0 | 71,210.7 | 2.72× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,208.5 | 3,014.5 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.0 | 4,350.0 | 2.72× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,486.3 | 37,974.3 | 2.73× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,306.5 | 70,547.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,395.8 | 37,543.2 | 2.73× faster |
| less equal | 3 elements | 260.7 | 95.5 | 2.73× faster |
| ones | 1,024 elements | 798.7 | 292.0 | 2.74× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 101,463.3 | 37,079.5 | 2.74× faster |
| left shift | 3 elements | 248.0 | 90.6 | 2.74× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,803.8 | 5,405.5 | 2.74× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,335.3 | 1,947.9 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,380.1 | 868.7 | 2.74× faster |
| Output reuse: rint | 8 × 3, float64 | 200.8 | 73.2 | 2.74× faster |
| Array method: min | 3 elements | 381.0 | 139.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,199.5 | 4,450.0 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,024.7 | 738.0 | 2.74× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,939.3 | 3,983.3 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,401.9 | 874.2 | 2.75× faster |
| Output reuse: negative | 8 × 3, float64 | 218.7 | 79.5 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 226.2 | 2.76× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,181.5 | 36,964.8 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 4,250.0 | 2.76× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,120.8 | 4,021.2 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 484.7 | 175.0 | 2.77× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 267,713.8 | 96,596.3 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,692.6 | 971.5 | 2.77× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,948.5 | 69,248.7 | 2.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.2 | 96.3 | 2.77× faster |
| eye | 32 × 32 | 1,048.0 | 377.7 | 2.77× faster |
| Arguments: reshape copy | 8 × 3, float64 | 763.7 | 275.2 | 2.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 400.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,414.8 | 869.1 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,449.5 | 1,600.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 264.9 | 95.1 | 2.79× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,298.7 | 2,618.5 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 975.0 | 349.6 | 2.79× faster |
| right shift | 3 elements | 253.1 | 90.7 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| full like | 1,024 elements | 882.7 | 316.3 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,650.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 295.0 | 105.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,123.8 | 759.4 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.6 | 250.8 | 2.80× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,302.5 | 2,967.5 | 2.80× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,572.8 | 95,266.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 3D vector addition | pre-existing rows | 273.1 | 97.5 | 2.80× faster |
| 2D vector subtraction | pre-existing rows | 268.5 | 95.8 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 208.7 | 74.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,600.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,547.7 | 908.2 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,462.1 | 877.0 | 2.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 669.9 | 238.3 | 2.81× faster |
| diagonal | 1 × 3 | 554.8 | 197.3 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,366.0 | 1,551.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,450.0 | 2.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,865.0 | 4,920.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 438.3 | 155.5 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 747.7 | 265.2 | 2.82× faster |
| diagonal | 32 × 32 | 555.0 | 196.7 | 2.82× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,679.3 | 1,304.0 | 2.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.0 | 75.0 | 2.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 208.5 | 73.7 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 671.5 | 237.5 | 2.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,158.5 | 1,470.5 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,105.0 | 743.2 | 2.83× faster |
| Output reuse: abs | 8 × 3, float64 | 223.8 | 79.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: invert | 8 × 3, int64 | 216.7 | 76.5 | 2.83× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,330.7 | 1,528.5 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 217.5 | 76.8 | 2.83× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,333.7 | 1,528.5 | 2.84× faster |
| fmin.different | 3 elements | 247.0 | 87.0 | 2.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 191,356.0 | 67,395.5 | 2.84× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,348.3 | 1,179.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 271.3 | 95.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 760.0 | 267.5 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,413.2 | 1,553.2 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 263.8 | 92.7 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 191,106.0 | 67,083.7 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 217.2 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| eye | 2 × 2 | 774.3 | 270.5 | 2.86× faster |
| arange: float dtype | 576 elements | 510.2 | 178.3 | 2.86× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,246.5 | 1,132.3 | 2.87× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,227.3 | 6,006.0 | 2.87× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,338.3 | 1,511.8 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 4,300.0 | 2.87× faster |
| 3D vector subtraction | pre-existing rows | 268.5 | 93.5 | 2.87× faster |
| Output reuse: positive | 8 × 3, float64 | 222.7 | 77.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,226.5 | 1,468.7 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 268.6 | 93.2 | 2.88× faster |
| arange | 1,024 elements | 671.7 | 233.0 | 2.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 222.0 | 77.0 | 2.88× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,115.8 | 733.3 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 5,750.0 | 2.89× faster |
| count nonzero | 3 elements | 237.5 | 82.3 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 715.6 | 247.3 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,638.7 | 911.7 | 2.89× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,104.0 | 725.7 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,049.5 | 4,500.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,238.2 | 1,113.3 | 2.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 5,600.0 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 340.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 847.5 | 291.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,651.2 | 910.2 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector component-wise division | pre-existing rows | 262.2 | 89.9 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,350.0 | 2.92× faster |
| copy | 3 elements | 314.7 | 107.7 | 2.92× faster |
| Arguments: interp period | 512 elements | 10,140.0 | 3,470.0 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,339.2 | 1,484.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,034.2 | 353.7 | 2.92× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,110.5 | 721.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,426.5 | 1,170.0 | 2.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 430.0 | 2.93× faster |
| flip | 1,024 elements | 347.0 | 118.3 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,920.3 | 993.0 | 2.94× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,974.3 | 671.3 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,250.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,624.0 | 891.8 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,422.5 | 1,159.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| flip | 3 elements | 360.3 | 122.0 | 2.95× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,407.8 | 6,570.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,399.2 | 812.0 | 2.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.2 | 94.1 | 2.96× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.9 | 214.8 | 2.96× faster |
| integer operator.equal | 3 elements, int64 | 270.4 | 91.3 | 2.96× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,636.7 | 64,695.5 | 2.96× faster |
| Array method: any | 3 elements | 769.3 | 259.5 | 2.96× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 116,603.0 | 39,299.8 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 270.1 | 90.9 | 2.97× faster |
| random.rand | 3 elements | 474.0 | 159.0 | 2.98× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,188.5 | 1,068.2 | 2.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 680.0 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,710.5 | 907.0 | 2.99× faster |
| Output reuse: trunc | 8 × 3, float64 | 216.8 | 72.5 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,196.9 | 734.8 | 2.99× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,520.7 | 1,512.0 | 2.99× faster |
| Output reuse: sum | 512 × 3, float64 | 4,910.2 | 1,642.2 | 2.99× faster |
| Output reuse: fabs | 8 × 3, float64 | 231.8 | 77.5 | 2.99× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,347.5 | 6,462.1 | 2.99× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,490.0 | 3,169.0 | 2.99× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,195.2 | 1,400.3 | 3.00× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,248.7 | 1,418.0 | 3.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,540.8 | 514.2 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,767.0 | 589.5 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 407.0 | 135.7 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 1,250.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| isclose | 128 × 128, strided int64, broadcast column | 49,839.8 | 16,601.5 | 3.00× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 116,785.8 | 38,898.8 | 3.00× faster |
| squeeze | 1 × 3 | 256.0 | 85.3 | 3.00× faster |
| Array method: prod | 3 elements | 443.0 | 147.2 | 3.01× faster |
| operator.left shift | 3 elements | 271.9 | 90.3 | 3.01× faster |
| logical and: int64 / float scalar first | 576 elements | 1,123.2 | 372.8 | 3.01× faster |
| integer operator.less equal | 3 elements, int64 | 275.4 | 91.4 | 3.01× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,038.8 | 1,007.0 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 264.9 | 87.6 | 3.02× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,688.2 | 34,922.5 | 3.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,783.8 | 4,884.2 | 3.03× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,206.0 | 1,058.0 | 3.03× faster |
| vstack | 1,024 elements | 1,772.5 | 584.5 | 3.03× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,405.0 | 2,768.7 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| interp.periodic | 1,024 elements | 25,342.0 | 8,337.8 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,557.0 | 511.3 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| normalize | 1,024 elements | 1,954.8 | 640.9 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,690.6 | 880.1 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 473.6 | 154.8 | 3.06× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.2 | 90.9 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 423.3 | 138.3 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,487.1 | 812.1 | 3.06× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.7 | 88.9 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,391.7 | 453.0 | 3.07× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 413.3 | 134.5 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,899.2 | 618.0 | 3.07× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 397.2 | 129.2 | 3.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,219.2 | 1,047.2 | 3.07× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 385.3 | 125.3 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 825.5 | 268.3 | 3.08× faster |
| int64 | scalar 1,024 | 217.0 | 70.5 | 3.08× faster |
| fliplr | 1,024 elements | 293.2 | 95.2 | 3.08× faster |
| intp | scalar 1,024 | 216.5 | 70.2 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,987.2 | 643.7 | 3.09× faster |
| intp | scalar 3 | 217.8 | 70.5 | 3.09× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 393.3 | 127.2 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,962.9 | 958.6 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,508.3 | 5,012.8 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,891.4 | 611.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,394.0 | 450.5 | 3.09× faster |
| fliplr | 3 elements | 284.7 | 92.0 | 3.10× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,174.0 | 702.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,600.0 | 3.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,267.3 | 1,054.5 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,450.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,843.0 | 916.4 | 3.10× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,041.7 | 657.0 | 3.11× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,337.7 | 34,827.2 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 608.2 | 195.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.0 | 4,000.0 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 742.6 | 238.3 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,285.2 | 3,934.9 | 3.12× faster |
| Arguments: fromiter count | 512 Python integers | 7,310.0 | 2,340.0 | 3.12× faster |
| logical and: int64 / float scalar | 576 elements | 1,161.0 | 371.5 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,350.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| int64 | scalar 3 | 220.7 | 70.5 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,415.3 | 451.6 | 3.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,449.5 | 1,100.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 432.0 | 137.8 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 175.0 | 3.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,007.2 | 639.5 | 3.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,262.2 | 1,039.0 | 3.14× faster |
| operator.xor | 3 elements | 285.0 | 90.7 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| random.rand | 1,024 elements | 4,052.0 | 1,286.8 | 3.15× faster |
| array equal | 1,024 elements | 1,177.2 | 373.7 | 3.15× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 625.0 | 3.15× faster |
| operator.right shift | 3 elements | 272.7 | 86.5 | 3.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 582.0 | 184.4 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,971.1 | 623.4 | 3.16× faster |
| fromiter | 1,024 elements | 14,168.0 | 4,475.5 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 899.9 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 599.9 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 362.0 | 114.2 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,225.0 | 701.6 | 3.17× faster |
| broadcast arrays | 1,024 elements | 940.3 | 296.3 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,204.3 | 694.1 | 3.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,028.1 | 637.1 | 3.18× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 145,644.3 | 45,663.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,050.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| trace | 32 × 32 | 811.5 | 254.0 | 3.19× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 263,190.8 | 82,336.3 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 18,119.7 | 5,663.1 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 703.1 | 219.5 | 3.20× faster |
| count nonzero | 1,024 elements | 538.7 | 168.0 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.0 | 138.8 | 3.21× faster |
| array equiv | 1,024 elements | 1,326.3 | 413.5 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 710.0 | 3.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,041.2 | 635.2 | 3.21× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,074.5 | 644.8 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 369.3 | 114.8 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,894.1 | 588.3 | 3.22× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,205.5 | 684.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.7 | 915.2 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| random.randint | 1,024 elements | 8,981.5 | 2,778.5 | 3.23× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,203.7 | 371.8 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 5,000.0 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,089.8 | 952.7 | 3.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 557.4 | 171.9 | 3.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 577.7 | 178.1 | 3.24× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,716.3 | 37,517.3 | 3.24× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,256.5 | 1,618.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,118.7 | 959.8 | 3.25× faster |
| ix | 1,024 elements | 1,672.6 | 514.7 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 705.9 | 217.2 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 116,689.3 | 35,884.8 | 3.25× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,431.0 | 1,362.2 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,912.5 | 895.3 | 3.25× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,042.2 | 627.7 | 3.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 713.3 | 219.1 | 3.25× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,662.3 | 817.8 | 3.26× faster |
| diff | 1,024 elements | 1,679.2 | 515.5 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.9 | 955.5 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.0 | 925.0 | 3.26× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,208.2 | 983.5 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,839.1 | 870.3 | 3.26× faster |
| random.uniform | 1,024 elements | 5,016.5 | 1,537.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| logical not | 1,024 elements | 700.5 | 214.6 | 3.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 166.0 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,222.5 | 373.2 | 3.28× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 142,248.0 | 43,378.5 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,892.6 | 882.0 | 3.28× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 117,564.5 | 35,819.0 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,208.2 | 368.0 | 3.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 357.2 | 108.7 | 3.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.8 | 228.1 | 3.29× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 125,465,725.0 | 38,094,169.7 | 3.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,012.8 | 611.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,371.1 | 719.5 | 3.30× faster |
| integer pow | 1,024 elements, int64 | 1,586.5 | 481.4 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 690.2 | 209.4 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 4,700.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,460.2 | 3,775.5 | 3.30× faster |
| ix | 3 elements | 1,671.0 | 506.2 | 3.30× faster |
| integer operator.subtract | 3 elements, int64 | 286.5 | 86.8 | 3.30× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,028.0 | 3,338.2 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 175.0 | 3.31× faster |
| integer power | 1,024 elements, int64 | 1,586.6 | 479.6 | 3.31× faster |
| broadcast arrays | 3 elements | 969.7 | 292.7 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,250.0 | 4,900.0 | 3.32× faster |
| trace | 1 × 3 | 793.2 | 238.7 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,867.5 | 862.9 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 3,590.0 | 1,080.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,296.1 | 690.2 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,411.7 | 723.8 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,428.0 | 1,327.6 | 3.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,056.6 | 916.4 | 3.34× faster |
| matmul | 3 elements | 480.4 | 143.9 | 3.34× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,757.0 | 1,423.8 | 3.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,972.0 | 79,781.3 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 720.0 | 3.35× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.8 | 166.4 | 3.35× faster |
| logical xor | 1,024 elements | 941.3 | 280.7 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 518.0 | 153.9 | 3.37× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 124,994.3 | 37,109.3 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 501.9 | 148.8 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.0 | 153.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,081.2 | 616.3 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,959.3 | 579.7 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,079.2 | 3,275.8 | 3.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 559.0 | 165.2 | 3.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,182.6 | 77,503.3 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,376.6 | 702.3 | 3.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 279,264.9 | 82,514.1 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,400.0 | 3.39× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,975.5 | 583.3 | 3.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,704.7 | 503.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,222.3 | 655.5 | 3.39× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,976.6 | 81,050.8 | 3.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,095.3 | 911.7 | 3.40× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,888.9 | 77,072.3 | 3.40× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,273.0 | 668.7 | 3.40× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.1 | 155.9 | 3.40× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,044.5 | 600.5 | 3.40× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 277,505.9 | 81,482.6 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 605.5 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,098.8 | 908.2 | 3.41× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 839.7 | 246.0 | 3.41× faster |
| Output reuse: add | 8 × 3, float64 | 358.5 | 105.0 | 3.41× faster |
| arange: float stop | 10,000 elements | 3,667.5 | 1,073.7 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.1 | 153.7 | 3.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,820.7 | 1,410.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.8 | 148.8 | 3.42× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,304.0 | 35,753.3 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 640.0 | 3.42× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,659.9 | 76,086.3 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 630.0 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 560.0 | 3.43× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,768.2 | 3,427.5 | 3.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 4,650.0 | 3.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,040.6 | 593.0 | 3.44× faster |
| positive | 1,024 elements | 663.1 | 192.7 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.3 | 148.4 | 3.45× faster |
| Arguments: take clip | 8 × 3, float64 | 741.0 | 215.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,129.0 | 615.5 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 279,895.0 | 80,828.0 | 3.46× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,684.8 | 486.5 | 3.46× faster |
| integer mod | 1,024 elements, int64 | 1,734.9 | 500.3 | 3.47× faster |
| vstack | 3 elements | 1,279.7 | 369.0 | 3.47× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,183.9 | 75,569.1 | 3.47× faster |
| vecdot | 3 elements | 433.2 | 124.8 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,002.3 | 288.5 | 3.47× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,268.8 | 13,889.3 | 3.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 949.5 | 3.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 156.6 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.8 | 144.6 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 18,112.0 | 5,206.2 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.7 | 149.9 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 977.8 | 281.0 | 3.48× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,763.0 | 3,377.2 | 3.48× faster |
| flatnonzero | 3 elements | 796.0 | 228.5 | 3.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,692.2 | 772.3 | 3.49× faster |
| Arguments: index range | 512 × 3, float64 | 17,085.0 | 4,900.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,264.2 | 2,082.7 | 3.49× faster |
| Array method: sum | 1,024 elements | 565.1 | 162.0 | 3.49× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,098.2 | 601.5 | 3.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,294.5 | 943.0 | 3.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 623.0 | 178.1 | 3.50× faster |
| integer remainder | 1,024 elements, int64 | 1,797.6 | 513.9 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.8 | 147.6 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 545.0 | 3.50× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 949.3 | 270.5 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.0 | 157.0 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 733.6 | 208.6 | 3.52× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 819.5 | 233.0 | 3.52× faster |
| Output reuse: divide | 8 × 3, float64 | 354.0 | 100.5 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 545.0 | 3.52× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 841.0 | 238.3 | 3.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,958.5 | 554.5 | 3.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.4 | 164.8 | 3.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 163.3 | 3.54× faster |
| linspace: dtype=bool | 512 samples | 3,645.0 | 1,030.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.0 | 150.5 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 156.2 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,225.0 | 627.3 | 3.55× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,295.5 | 34,701.5 | 3.55× faster |
| diff | 3 elements | 1,453.2 | 408.7 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 916.7 | 257.7 | 3.56× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,422.0 | 14,721.8 | 3.56× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,428.5 | 681.5 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,198.8 | 897.6 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,885.1 | 807.8 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.2 | 147.6 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.7 | 145.4 | 3.57× faster |
| mod | 1,024 elements | 4,993.8 | 1,396.4 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.8 | 147.6 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,519.2 | 703.0 | 3.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,058.6 | 574.2 | 3.59× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| ones like | 1,024 elements | 1,055.3 | 294.3 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 627.7 | 175.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,339.3 | 1,487.2 | 3.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,601.3 | 445.5 | 3.59× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,739.8 | 3,542.8 | 3.60× faster |
| identity | 32 × 32 | 1,491.7 | 414.8 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,647.2 | 735.9 | 3.60× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,146.0 | 874.0 | 3.60× faster |
| Array method: prod | 1,024 elements | 1,715.2 | 476.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 999.9 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 661.7 | 183.6 | 3.60× faster |
| Output reuse: positive | 512 × 3, float64 | 791.3 | 219.5 | 3.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,338.3 | 370.5 | 3.61× faster |
| Arguments: var correction | 512 × 3, float64 | 14,510.0 | 4,015.0 | 3.61× faster |
| take | 1,024 elements | 1,413.5 | 391.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 932.0 | 257.8 | 3.62× faster |
| stack | 1,024 elements | 1,877.8 | 518.6 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,664.8 | 735.9 | 3.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 124,368.3 | 34,334.8 | 3.62× faster |
| ravel multi index | 3 elements | 639.5 | 176.5 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 623.0 | 171.9 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 536.4 | 147.9 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,960.0 | 540.0 | 3.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 749.0 | 206.3 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| divmod | 3 elements | 582.8 | 160.2 | 3.64× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,859.0 | 2,983.8 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,685.0 | 1,560.0 | 3.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,553.7 | 426.2 | 3.65× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,453.5 | 673.0 | 3.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 496.7 | 136.2 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.8 | 118.7 | 3.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,780.0 | 1,310.0 | 3.65× faster |
| squared length | 16,384 values, packed bool | 812.0 | 222.5 | 3.65× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 230.0 | 3.65× faster |
| argmax | 1,024 elements | 1,075.5 | 294.0 | 3.66× faster |
| array equal | 3 elements | 879.3 | 240.2 | 3.66× faster |
| Arguments: take wrap | 8 × 3, float64 | 751.2 | 205.2 | 3.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 109,705.8 | 29,963.3 | 3.66× faster |
| integer divide | 3 elements, int64 | 561.2 | 153.2 | 3.66× faster |
| count nonzero | 16,384 values, packed bool | 816.0 | 222.7 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,271.7 | 891.5 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 631.2 | 171.9 | 3.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.0 | 181.3 | 3.67× faster |
| remainder | 1,024 elements | 5,243.5 | 1,426.0 | 3.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 128,086.8 | 34,805.3 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.4 | 117.5 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,824.6 | 767.2 | 3.68× faster |
| Output reuse: maximum | 8 × 3, float64 | 366.5 | 99.5 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 610.0 | 3.69× faster |
| Output reuse: mean | 512 × 3, float64 | 6,033.5 | 1,634.7 | 3.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,991.0 | 539.1 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 731.6 | 198.0 | 3.69× faster |
| linspace: dtype=int64 | 512 samples | 4,250.0 | 1,150.0 | 3.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 365.2 | 98.8 | 3.70× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 110,749.8 | 29,941.3 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,811.3 | 489.4 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 468.3 | 126.3 | 3.71× faster |
| integer true divide | 3 elements, int64 | 558.5 | 150.5 | 3.71× faster |
| squared length | 128 values, packed bool | 208.0 | 56.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 809.7 | 218.0 | 3.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,641.0 | 1,249.0 | 3.72× faster |
| array equiv | 3 elements | 1,125.0 | 302.7 | 3.72× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 182,616.5 | 49,143.5 | 3.72× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 39,167,801.5 | 10,539,367.2 | 3.72× faster |
| rollaxis | 1 × 3 | 518.5 | 139.5 | 3.72× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,839.9 | 3,716.3 | 3.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,575.4 | 691.4 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 720.7 | 193.4 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,488.3 | 667.2 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,952.2 | 1,326.8 | 3.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,621.7 | 1,237.8 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 634.4 | 169.5 | 3.74× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,904.0 | 1,310.3 | 3.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,343.0 | 7,033.5 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 830.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 637.5 | 169.5 | 3.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 826.7 | 219.8 | 3.76× faster |
| Output reuse: multiply | 8 × 3, float64 | 361.5 | 96.0 | 3.77× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.8 | 118.9 | 3.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.0 | 113.3 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,649.5 | 1,233.6 | 3.77× faster |
| rollaxis | 16 × 64 | 511.0 | 135.5 | 3.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,724.6 | 457.0 | 3.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,164.1 | 573.4 | 3.77× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,192.0 | 1,107.5 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.6 | 112.0 | 3.79× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,754.8 | 6,266.3 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 435.1 | 114.8 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,084.9 | 1,340.0 | 3.79× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.5 | 212.0 | 3.79× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,601.0 | 1,212.0 | 3.80× faster |
| Output reuse: subtract | 8 × 3, float64 | 362.7 | 95.5 | 3.80× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,602.5 | 1,211.5 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,857.3 | 1,540.5 | 3.80× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 885.2 | 232.8 | 3.80× faster |
| Array method: any | 1,024 elements | 995.7 | 261.8 | 3.80× faster |
| where | 1,024 elements | 1,142.4 | 300.0 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 564.5 | 148.2 | 3.81× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,284.5 | 47,334.0 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,125.0 | 1,345.0 | 3.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.4 | 115.3 | 3.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,437.2 | 1,164.2 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.5 | 111.7 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,275.0 | 1,900.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,499.9 | 1,172.6 | 3.84× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,113.3 | 550.4 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 173.4 | 3.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 731.2 | 190.2 | 3.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,299.6 | 858.2 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 705.5 | 182.8 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,153.5 | 557.8 | 3.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,716.8 | 444.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 3D vector addition | existing row, tuple as right operand | 433.3 | 112.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,627.7 | 27,745.7 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,151.9 | 554.7 | 3.88× faster |
| identity | 2 × 2 | 1,157.7 | 298.2 | 3.88× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,753.0 | 5,858.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.4 | 115.6 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,674.0 | 1,201.2 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.8 | 113.2 | 3.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector addition | existing row, tuple as right operand | 433.7 | 111.0 | 3.91× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,770.8 | 1,221.5 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.4 | 116.6 | 3.91× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,968.3 | 3,573.5 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,222.2 | 824.2 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,169.2 | 27,101.0 | 3.92× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,563.8 | 1,164.0 | 3.92× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,801.7 | 459.5 | 3.92× faster |
| matmul | 1,024 elements | 932.3 | 237.5 | 3.93× faster |
| squared distance | 1,024 elements | 1,371.1 | 349.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,248.4 | 572.3 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,094.9 | 532.8 | 3.93× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,082.5 | 5,868.0 | 3.93× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,927.0 | 1,252.0 | 3.94× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,996.5 | 27,180.2 | 3.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 463.3 | 117.5 | 3.94× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,243.0 | 27,454.5 | 3.94× faster |
| count nonzero | 128 values, packed bool | 196.3 | 49.7 | 3.94× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 928.8 | 235.0 | 3.95× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,521.5 | 3,416.0 | 3.96× faster |
| where | 3 elements | 515.1 | 129.9 | 3.96× faster |
| Array method: sum | 3 elements | 378.4 | 95.4 | 3.97× faster |
| squared length | 128 values, stepped bool | 224.0 | 56.3 | 3.98× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,308.2 | 577.7 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 744.9 | 186.3 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,813.5 | 2,697.8 | 4.01× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,141.8 | 534.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 680.1 | 169.5 | 4.01× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,105.5 | 524.5 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,628.1 | 654.7 | 4.01× faster |
| arange: float dtype | 10,000 elements | 3,684.5 | 917.5 | 4.02× faster |
| degrees | 1,024 elements | 1,211.0 | 301.5 | 4.02× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,493.7 | 27,246.3 | 4.02× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,406.2 | 1,096.3 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.5 | 113.1 | 4.02× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,063.8 | 512.3 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 565.8 | 140.4 | 4.03× faster |
| linalg.norm | 1,024 elements | 1,293.9 | 320.2 | 4.04× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,326.0 | 821.3 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 459.8 | 113.3 | 4.06× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,354.0 | 824.5 | 4.07× faster |
| repeat | 1,024 elements | 1,998.5 | 491.0 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 738.3 | 181.3 | 4.07× faster |
| deg2rad | 1,024 elements | 1,204.9 | 295.7 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 735.5 | 180.5 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,402.0 | 589.1 | 4.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.1 | 563.3 | 4.09× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,770.5 | 3,120.2 | 4.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,671.0 | 26,501.0 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 729.3 | 177.7 | 4.10× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,649.0 | 1,132.8 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 899.9 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| hstack | 1,024 elements | 1,518.8 | 368.7 | 4.12× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,476.7 | 600.2 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,098.0 | 749.2 | 4.14× faster |
| interp.unordered | 3 elements | 605.0 | 146.2 | 4.14× faster |
| rad2deg | 1,024 elements | 1,222.3 | 295.4 | 4.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 815.6 | 196.5 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,744.7 | 1,141.5 | 4.16× faster |
| radians | 1,024 elements | 1,220.5 | 293.6 | 4.16× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,423.3 | 1,062.3 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 461.0 | 110.7 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,460.7 | 830.3 | 4.17× faster |
| meshgrid | two 32-element vectors | 7,920.0 | 1,900.0 | 4.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,316.0 | 795.0 | 4.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 45.3 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 550.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 759.0 | 181.3 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,216.0 | 528.9 | 4.19× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,635.5 | 1,105.8 | 4.19× faster |
| Output reuse: round | 512 × 3, float64 | 912.7 | 217.5 | 4.20× faster |
| broadcast shapes | 3 elements | 978.5 | 233.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| array | 1,024 elements | 18,931.0 | 4,505.4 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,415.0 | 1,050.0 | 4.20× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,018.5 | 14,981.0 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 762.9 | 181.3 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 43.7 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| full like | 3 elements | 623.5 | 147.5 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 763.3 | 180.5 | 4.23× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,553.0 | 602.7 | 4.24× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 109,671.0 | 25,879.3 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 841.4 | 198.4 | 4.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,792.2 | 1,129.5 | 4.24× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.5 | 183.5 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,109.3 | 730.5 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,654.7 | 5,313.0 | 4.26× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,444.9 | 573.0 | 4.27× faster |
| integer divide | 1,024 elements, int64 | 1,404.9 | 328.7 | 4.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,220.0 | 6,135.0 | 4.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,214.8 | 518.0 | 4.28× faster |
| broadcast shapes | 1,024 elements | 952.7 | 222.7 | 4.28× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,857.0 | 1,135.5 | 4.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 744.1 | 173.8 | 4.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 495.0 | 4.28× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,400.8 | 793.7 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 187.5 | 43.8 | 4.29× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,469.7 | 808.8 | 4.29× faster |
| stack | 3 elements | 1,341.0 | 312.4 | 4.29× faster |
| interp | 3 elements | 602.0 | 140.3 | 4.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,885.9 | 671.9 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 181.3 | 42.2 | 4.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,214.5 | 514.1 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 858.6 | 199.2 | 4.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,752.7 | 1,101.7 | 4.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 405.0 | 4.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,157.2 | 267.8 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 712.9 | 164.8 | 4.32× faster |
| full | 3 elements | 498.5 | 115.3 | 4.33× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 215,585.8 | 49,839.8 | 4.33× faster |
| cumsum | 1,024 elements | 4,683.7 | 1,082.2 | 4.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,422.7 | 559.4 | 4.33× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,006.5 | 463.3 | 4.33× faster |
| operator.matmul | 3 elements | 444.0 | 102.5 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,305.5 | 532.0 | 4.33× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,902.7 | 1,128.3 | 4.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,563.7 | 359.8 | 4.35× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,566.0 | 1,049.5 | 4.35× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,089.3 | 1,169.0 | 4.35× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 312.5 | 71.8 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,265.0 | 520.0 | 4.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,781.0 | 1,097.2 | 4.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,351.2 | 309.3 | 4.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 778.9 | 177.7 | 4.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,440.5 | 1,013.3 | 4.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,453.1 | 559.4 | 4.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 11,285.0 | 2,571.2 | 4.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,308.6 | 525.8 | 4.39× faster |
| integer true divide | 1,024 elements, int64 | 1,400.5 | 318.8 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 835.0 | 190.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,250.0 | 4.40× faster |
| Output reuse: equal | 8 × 3, float64 | 370.7 | 84.3 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,556.0 | 807.0 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,343.3 | 531.6 | 4.41× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 110,869.0 | 25,109.8 | 4.42× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,494.7 | 1,017.2 | 4.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,581.5 | 1,036.3 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 490.0 | 4.43× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,373.7 | 987.2 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,529.0 | 1,021.5 | 4.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,177.3 | 716.4 | 4.44× faster |
| vecdot | 1,024 elements | 857.5 | 193.3 | 4.44× faster |
| indices | 32 × 32 | 2,564.8 | 577.5 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 845.0 | 190.0 | 4.45× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,574.3 | 6,197.5 | 4.45× faster |
| Output reuse: greater | 8 × 3, float64 | 370.7 | 83.3 | 4.45× faster |
| Output reuse: not equal | 8 × 3, float64 | 350.8 | 78.8 | 4.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 370.0 | 83.0 | 4.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,261.0 | 730.5 | 4.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,094.5 | 469.0 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,890.2 | 646.9 | 4.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.5 | 175.8 | 4.47× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,945.0 | 434.8 | 4.47× faster |
| all | 1,024 elements | 1,377.5 | 307.0 | 4.49× faster |
| Arguments: index range | 8 × 3, float64 | 1,447.0 | 322.5 | 4.49× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,095.5 | 1,135.5 | 4.49× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 818.8 | 182.4 | 4.49× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 134,035.0 | 29,796.8 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,638.5 | 1,031.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,221.5 | 714.2 | 4.51× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,454.5 | 765.5 | 4.51× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 190.0 | 4.53× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,675.0 | 370.0 | 4.53× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 640.0 | 4.53× faster |
| Output reuse: less equal | 8 × 3, float64 | 366.0 | 80.8 | 4.53× faster |
| Output reuse: less | 8 × 3, float64 | 363.5 | 80.0 | 4.54× faster |
| Output reuse: hypot | 512 × 3, float64 | 6,359.0 | 1,398.8 | 4.55× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 113,812.3 | 25,013.3 | 4.55× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 199.2 | 43.8 | 4.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 610.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,401.5 | 307.5 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 73.0 | 4.56× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,464.2 | 758.2 | 4.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,850.0 | 840.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 134,173.8 | 29,251.3 | 4.59× faster |
| zeros like | 1,024 elements | 924.6 | 201.5 | 4.59× faster |
| Arguments: searchsorted right | 8 elements | 726.0 | 158.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,794.0 | 825.5 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,478.1 | 2,494.5 | 4.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 470.0 | 4.62× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,383.7 | 732.5 | 4.62× faster |
| around | 1,024 elements | 993.7 | 215.0 | 4.62× faster |
| hypot | 1,024 elements | 4,290.8 | 927.0 | 4.63× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 404.3 | 87.3 | 4.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,874.9 | 6,230.0 | 4.63× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,350.5 | 722.2 | 4.64× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,221.1 | 65,745.2 | 4.64× faster |
| Output reuse: amax | 512 × 3, float64 | 9,613.0 | 2,068.7 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,257.0 | 700.8 | 4.65× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,577.0 | 28,478.3 | 4.66× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 408.7 | 87.7 | 4.66× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,970.5 | 423.0 | 4.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,080.5 | 231.7 | 4.66× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 196.9 | 42.2 | 4.67× faster |
| Array protocol: iter | 1,024 int64 elements | 24,564.7 | 5,258.7 | 4.67× faster |
| clip | 1,024 elements | 1,741.7 | 372.7 | 4.67× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,445.0 | 5,865.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,889.8 | 831.3 | 4.68× faster |
| 3D vector dot product | pre-existing rows | 350.2 | 74.6 | 4.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,260.0 | 480.0 | 4.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,616.3 | 342.7 | 4.72× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,482.5 | 27,877.5 | 4.72× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,241.2 | 2,168.3 | 4.72× faster |
| repeat | 3 elements | 692.5 | 146.5 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.2 | 801.6 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,970.3 | 2,529.3 | 4.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,285.0 | 6,185.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,043.0 | 219.5 | 4.75× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,621.0 | 972.5 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 610.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,889.4 | 2,499.6 | 4.76× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,840.2 | 22,641.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,617.5 | 759.0 | 4.77× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,341.0 | 700.7 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,976.9 | 2,510.9 | 4.77× faster |
| argwhere | 1,024 elements | 3,701.6 | 775.8 | 4.77× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,755.5 | 5,606.0 | 4.77× faster |
| round | 1,024 elements | 898.8 | 188.1 | 4.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,370.0 | 705.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,297.7 | 689.1 | 4.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 990.0 | 4.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,276.2 | 475.4 | 4.79× faster |
| distance | 1,024 elements | 1,941.4 | 405.3 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,490.2 | 518.7 | 4.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,852.3 | 802.3 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,321.9 | 275.0 | 4.81× faster |
| unique: return index | 512 elements | 8,654.9 | 1,800.0 | 4.81× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 210.0 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,667.6 | 762.5 | 4.81× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,546.7 | 944.8 | 4.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,895.2 | 22,200.0 | 4.82× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,298.2 | 684.0 | 4.82× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,432.1 | 5,262.1 | 4.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,853.5 | 22,311.2 | 4.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 370.0 | 4.84× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,375.7 | 697.7 | 4.84× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,589.0 | 9,826.3 | 4.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,473.7 | 717.2 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,716.8 | 767.0 | 4.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,663.5 | 1,168.3 | 4.85× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 309,871.8 | 63,898.5 | 4.85× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,551.3 | 11,247.0 | 4.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,967.5 | 611.3 | 4.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,351.0 | 689.8 | 4.86× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,581.0 | 940.7 | 4.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,495.3 | 512.1 | 4.87× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,943.8 | 23,780.3 | 4.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,185.0 | 653.0 | 4.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,140.0 | 642.2 | 4.89× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,416.5 | 22,138.5 | 4.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,666.7 | 340.2 | 4.90× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,453.2 | 704.5 | 4.90× faster |
| broadcast to | 1,024 elements | 1,662.7 | 339.0 | 4.90× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,800.6 | 61,255.5 | 4.91× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,143.3 | 640.0 | 4.91× faster |
| Output reuse: prod | 512 × 3, float64 | 4,339.5 | 882.3 | 4.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,638.0 | 333.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,680.8 | 544.1 | 4.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,977.3 | 604.3 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,324.7 | 674.5 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.8 | 809.4 | 4.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 390.0 | 4.95× faster |
| ptp | 1,024 elements | 1,783.5 | 360.3 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,787.3 | 360.7 | 4.95× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,378.0 | 681.5 | 4.96× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,088.3 | 2,837.7 | 4.96× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,803.8 | 363.3 | 4.97× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,235.8 | 1,254.5 | 4.97× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,685.3 | 339.0 | 4.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 220.0 | 4.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.2 | 73.5 | 4.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,246.0 | 1,050.8 | 4.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,124.9 | 1,025.4 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 390.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,641.6 | 60,523.8 | 5.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,130.5 | 23,019.3 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,380.5 | 275.8 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 380.0 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,390.8 | 675.8 | 5.02× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,480.8 | 22,988.8 | 5.02× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 169,040.5 | 33,640.0 | 5.02× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 699.0 | 139.0 | 5.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 425.0 | 84.5 | 5.03× faster |
| inner | 1,024 elements | 921.8 | 183.2 | 5.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,848.0 | 764.1 | 5.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 442.2 | 87.7 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,550.0 | 1,100.0 | 5.05× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,702.5 | 6,876.7 | 5.05× faster |
| moveaxis | 1 × 3 | 2,158.7 | 427.5 | 5.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 427.0 | 84.5 | 5.05× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,561.3 | 1,100.0 | 5.06× faster |
| prod | 1,024 elements | 2,229.5 | 440.2 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,395.3 | 275.4 | 5.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,614.8 | 712.3 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,046.3 | 59,907.2 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,557.1 | 55,262.5 | 5.08× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,758.0 | 346.3 | 5.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,208.0 | 631.5 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 370.0 | 5.08× faster |
| moveaxis | 16 × 64 | 2,155.2 | 424.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D vector dot product | pre-existing rows | 371.8 | 73.1 | 5.09× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,230.0 | 635.0 | 5.09× faster |
| linalg.det | 32 × 32 | 6,302.8 | 1,238.3 | 5.09× faster |
| Output reuse: argmax | 8 × 3, float64 | 743.3 | 146.0 | 5.09× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 116,693.3 | 22,910.3 | 5.09× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,317.5 | 22,423.3 | 5.10× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,679.0 | 329.3 | 5.10× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,237.0 | 634.3 | 5.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,428.4 | 38,254.7 | 5.11× faster |
| broadcast to | 3 elements | 1,711.5 | 335.0 | 5.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,121.4 | 1,002.3 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,305.8 | 255.5 | 5.11× faster |
| dot | 3 elements | 398.7 | 77.9 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,419.5 | 471.9 | 5.13× faster |
| inner | 3 elements | 481.3 | 93.7 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,237.7 | 825.5 | 5.13× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,324.4 | 1,815.8 | 5.14× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,381.7 | 658.5 | 5.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,231.2 | 629.0 | 5.14× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 780.3 | 151.7 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,526.5 | 296.9 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,446.9 | 38,583.2 | 5.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,932.2 | 1,152.5 | 5.15× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,899.8 | 54,469.0 | 5.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,410.8 | 58,446.0 | 5.16× faster |
| 3D vector squared length | pre-existing rows | 383.9 | 74.4 | 5.16× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 8,220.0 | 1,592.5 | 5.16× faster |
| dot | 1,024 elements | 829.3 | 160.5 | 5.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 410.0 | 5.17× faster |
| interp | 1,024 elements | 3,528.7 | 682.2 | 5.17× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 118,658.3 | 22,931.8 | 5.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,523.8 | 487.5 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,275.5 | 632.0 | 5.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,016.0 | 774.5 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,118.7 | 215.6 | 5.19× faster |
| bincount | 1,024 elements | 1,257.2 | 242.2 | 5.19× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 316.4 | 60.9 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,548.4 | 490.6 | 5.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 60.9 | 5.21× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,195.5 | 613.8 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,508.6 | 289.1 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,140.2 | 600.4 | 5.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,828.0 | 21,749.0 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 907.8 | 173.4 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 855.5 | 163.3 | 5.24× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,196.0 | 610.0 | 5.24× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,317.7 | 633.0 | 5.24× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,679.0 | 320.2 | 5.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,794.5 | 532.0 | 5.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,548.8 | 57,583.9 | 5.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,442.2 | 1,225.8 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,388.3 | 263.3 | 5.27× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,193.2 | 604.8 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,457.0 | 275.8 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 107,905.0 | 20,377.5 | 5.30× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,924.0 | 19,811.8 | 5.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,896.3 | 57,323.5 | 5.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,053.0 | 951.0 | 5.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,974.7 | 935.5 | 5.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,971.5 | 558.6 | 5.32× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,758.0 | 517.5 | 5.33× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 246,548.3 | 46,246.8 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 450.0 | 5.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,058.8 | 57,054.3 | 5.35× faster |
| array split | 1,024 elements | 4,536.2 | 847.5 | 5.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D vector squared length | pre-existing rows | 394.0 | 73.5 | 5.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.0 | 1,200.0 | 5.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,983.7 | 1,112.3 | 5.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,557.8 | 475.0 | 5.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,686.7 | 870.2 | 5.39× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,995.2 | 741.5 | 5.39× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,213.5 | 596.2 | 5.39× faster |
| determinant | 32 × 32 | 6,558.1 | 1,212.2 | 5.41× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,952.3 | 56,539.8 | 5.41× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 213,838.5 | 39,509.3 | 5.41× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,580.7 | 292.0 | 5.41× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,580.9 | 55,498.9 | 5.42× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,915.7 | 1,090.3 | 5.43× faster |
| squared length | 1,024 elements | 863.2 | 159.1 | 5.43× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,547.5 | 1,756.5 | 5.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Array method: mean | 1,024 elements | 1,654.5 | 304.0 | 5.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,266.3 | 55,307.7 | 5.45× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,273.5 | 598.5 | 5.47× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,043.7 | 372.7 | 5.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,748.7 | 1,048.0 | 5.49× faster |
| Output reuse: left shift | 8 × 3, int64 | 432.5 | 78.8 | 5.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,208.8 | 55,909.2 | 5.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,180.0 | 760.0 | 5.50× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,242.1 | 55,485.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,535.0 | 460.0 | 5.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,945.5 | 896.7 | 5.51× faster |
| nonzero | 1,024 elements | 2,489.7 | 450.7 | 5.52× faster |
| hstack | 3 elements | 931.7 | 168.5 | 5.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.5 | 716.2 | 5.53× faster |
| flatnonzero | 1,024 elements | 2,893.2 | 523.0 | 5.53× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,773.1 | 55,629.0 | 5.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,519.9 | 455.5 | 5.53× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,325.0 | 420.0 | 5.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 346.1 | 62.5 | 5.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,955.2 | 533.5 | 5.54× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,389.2 | 611.5 | 5.54× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,340.7 | 1,141.0 | 5.56× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.8 | 79.3 | 5.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 909.0 | 163.3 | 5.57× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,068.5 | 371.5 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,357.0 | 1,679.3 | 5.57× faster |
| split | 1,024 elements | 5,014.2 | 898.5 | 5.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,238.8 | 54,511.5 | 5.58× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,539.3 | 453.0 | 5.61× faster |
| split | 3 elements | 4,382.7 | 779.5 | 5.62× faster |
| isneginf | 1,024 elements | 1,215.0 | 216.0 | 5.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,502.0 | 617.7 | 5.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 580.0 | 5.67× faster |
| Output reuse: stack | 512 × 3, float64 | 4,960.2 | 874.0 | 5.68× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,624.0 | 6,452.2 | 5.68× faster |
| diagflat | 32 elements | 2,736.7 | 481.8 | 5.68× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 897.6 | 157.8 | 5.69× faster |
| ravel multi index | 1,024 elements | 3,725.5 | 654.3 | 5.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,376.5 | 241.0 | 5.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,545.0 | 619.2 | 5.72× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,666.3 | 49,342.0 | 5.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,344.5 | 583.8 | 5.73× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,075.0 | 1,231.3 | 5.75× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,776.2 | 1,352.3 | 5.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 899.2 | 156.2 | 5.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,580.8 | 49,060.5 | 5.76× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,951.8 | 338.2 | 5.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,825.3 | 662.7 | 5.77× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,203.5 | 208.5 | 5.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,158.5 | 547.0 | 5.77× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,183.5 | 550.3 | 5.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,380.2 | 583.7 | 5.79× faster |
| meshgrid | two 3-element vectors | 7,264.8 | 1,252.5 | 5.80× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,325.3 | 4,867.7 | 5.82× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,417.0 | 587.0 | 5.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,136.7 | 537.5 | 5.84× faster |
| around | 3 elements | 705.0 | 120.8 | 5.84× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,226.5 | 552.5 | 5.84× faster |
| ones | 3 elements | 540.3 | 92.5 | 5.84× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,920.0 | 670.0 | 5.85× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,022.2 | 1,197.5 | 5.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,980.0 | 1,190.0 | 5.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,341.2 | 1,080.8 | 5.87× faster |
| array split | 3 elements | 4,003.0 | 680.2 | 5.88× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,296.3 | 559.7 | 5.89× faster |
| coplanar: integer points | 10,000 elements | 76,528.4 | 12,989.2 | 5.89× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 345.3 | 58.6 | 5.89× faster |
| take | 3 elements | 680.8 | 115.5 | 5.89× faster |
| Output reuse: amin | 512 × 3, float64 | 9,572.7 | 1,623.0 | 5.90× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 360.9 | 60.9 | 5.92× faster |
| amax | 1,024 elements | 1,126.5 | 190.0 | 5.93× faster |
| amin | 1,024 elements | 1,111.7 | 187.4 | 5.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,286.5 | 1,227.5 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,501.7 | 924.2 | 5.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,542.1 | 426.2 | 5.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,300.5 | 888.0 | 5.97× faster |
| Array method: mean | 3 elements | 1,446.5 | 242.0 | 5.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,160.8 | 528.5 | 5.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,260.5 | 544.0 | 5.99× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,878.0 | 980.3 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 445.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,234.7 | 538.7 | 6.00× faster |
| squared length | 3 elements | 431.7 | 71.7 | 6.02× faster |
| Arguments: std correction | 512 × 3, float64 | 15,030.0 | 2,495.0 | 6.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,080.0 | 2,500.0 | 6.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,221.2 | 533.7 | 6.04× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,940.3 | 46,648.3 | 6.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,254.3 | 46,666.3 | 6.07× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,378.0 | 46,502.5 | 6.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,156.2 | 354.8 | 6.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,085.0 | 2,970.0 | 6.09× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,255.5 | 534.2 | 6.09× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,417.8 | 46,328.2 | 6.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,259.0 | 534.5 | 6.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,304.1 | 213.8 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| isclose | 1,024 elements | 10,692.2 | 1,752.5 | 6.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,234.5 | 529.5 | 6.11× faster |
| expand dims | 1,024 elements | 1,215.7 | 199.0 | 6.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,489.7 | 570.5 | 6.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,087.3 | 46,508.8 | 6.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,805.0 | 2,415.0 | 6.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,914.3 | 637.5 | 6.14× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,213.7 | 1,174.5 | 6.14× faster |
| argmin | 1,024 elements | 1,074.0 | 174.7 | 6.15× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,026.3 | 46,366.3 | 6.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 348,073.7 | 56,490.0 | 6.16× faster |
| Output reuse: std | 512 × 3, float64 | 16,128.2 | 2,617.0 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,700.3 | 924.2 | 6.17× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,142.2 | 1,965.5 | 6.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| random.uniform | 3 elements | 1,215.0 | 196.0 | 6.20× faster |
| expand dims | 3 elements | 1,223.5 | 196.5 | 6.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,350.0 | 1,180.0 | 6.23× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 7,864.0 | 1,260.7 | 6.24× faster |
| Output reuse: var | 512 × 3, float64 | 15,660.2 | 2,509.2 | 6.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,372.5 | 539.8 | 6.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 600.0 | 6.25× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,914.0 | 625.5 | 6.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,886.1 | 45,503.0 | 6.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,375.7 | 538.3 | 6.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 880.0 | 6.28× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,352.1 | 44,914.5 | 6.29× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 278,444.8 | 44,247.5 | 6.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,234.5 | 672.0 | 6.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,533.0 | 718.5 | 6.31× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 348,557.9 | 55,229.0 | 6.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 985.0 | 156.0 | 6.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,060.0 | 2,530.0 | 6.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,070.0 | 638.7 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 520.0 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 909.5 | 142.0 | 6.40× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,230.9 | 44,328.7 | 6.41× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,323.5 | 8,301.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,045.2 | 2,027.5 | 6.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,796.2 | 590.0 | 6.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,673.2 | 726.3 | 6.43× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,064.0 | 4,047.2 | 6.44× faster |
| Arguments: unique options | 512 elements | 17,734.9 | 2,745.0 | 6.46× faster |
| searchsorted | 3 elements | 664.2 | 102.8 | 6.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,330.9 | 514.8 | 6.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,262.7 | 195.0 | 6.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,100.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| ones like | 3 elements | 771.5 | 118.5 | 6.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 367.2 | 56.2 | 6.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,305.0 | 2,340.0 | 6.54× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 292,935.1 | 44,631.5 | 6.56× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,270.7 | 498.0 | 6.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 600.0 | 6.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,921.1 | 43,273.7 | 6.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,526.1 | 42,860.5 | 6.59× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,451.5 | 523.5 | 6.59× faster |
| outer | 3 elements | 1,190.8 | 180.2 | 6.61× faster |
| diagflat | 3 elements | 2,450.0 | 369.2 | 6.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 402,312.0 | 60,629.5 | 6.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,341.4 | 1,407.4 | 6.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,840.0 | 575.8 | 6.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,955.0 | 2,385.0 | 6.69× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 371,954.9 | 55,571.0 | 6.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 385,481.2 | 57,574.5 | 6.70× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 8,378.7 | 1,249.0 | 6.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,689.7 | 251.2 | 6.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,965.0 | 1,180.0 | 6.75× faster |
| linspace: dtype=float64 | 8 samples | 3,080.0 | 455.0 | 6.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,692.3 | 544.8 | 6.78× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 430.0 | 6.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 378,185.4 | 55,688.2 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,690.5 | 248.2 | 6.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,338.0 | 489.7 | 6.82× faster |
| linspace | 1,024 elements | 3,391.6 | 497.1 | 6.82× faster |
| unique: return index | 8 elements | 2,970.0 | 435.0 | 6.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 400,219.5 | 58,595.5 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,038.5 | 298.2 | 6.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 390.0 | 6.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,802.7 | 262.7 | 6.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,020.5 | 148.5 | 6.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,955.0 | 430.0 | 6.87× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 381,244.4 | 55,376.7 | 6.88× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 486.0 | 70.5 | 6.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,789.2 | 259.3 | 6.90× faster |
| logical and: int64 / int scalar | 10,000 elements | 8,568.0 | 1,241.0 | 6.90× faster |
| isposinf | 1,024 elements | 1,518.2 | 219.8 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| isneginf | 3 elements | 874.5 | 125.5 | 6.97× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 528.0 | 75.5 | 6.99× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,956.0 | 564.7 | 7.00× faster |
| round | 3 elements | 666.2 | 94.9 | 7.02× faster |
| logical and: int64 / int scalar first | 10,000 elements | 8,711.7 | 1,240.2 | 7.02× faster |
| linspace: retstep=True | 8 samples | 2,680.0 | 380.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Array method: all | 3 elements | 620.4 | 87.9 | 7.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,455.5 | 489.1 | 7.07× faster |
| tile | 1,024 elements | 2,407.5 | 340.5 | 7.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,725.0 | 385.0 | 7.08× faster |
| argmax | 3 elements | 781.5 | 110.0 | 7.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 900.0 | 7.11× faster |
| allclose | 1,024 elements | 12,137.7 | 1,702.5 | 7.13× faster |
| linspace: dtype=bool | 8 samples | 3,290.0 | 460.0 | 7.15× faster |
| logical and: int64 / int scalar first | 576 elements | 1,205.3 | 167.5 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| cumsum | 3 elements | 1,079.7 | 149.7 | 7.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.6 | 317.2 | 7.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,765.0 | 3,550.0 | 7.26× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,380.0 | 190.0 | 7.26× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,061.9 | 28,232.0 | 7.26× faster |
| any | 3 elements | 1,258.2 | 172.5 | 7.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,104.2 | 562.0 | 7.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,407.0 | 465.8 | 7.32× faster |
| linspace: endpoint=False | 8 samples | 2,535.0 | 340.0 | 7.46× faster |
| sum | 1,024 elements | 1,185.8 | 158.9 | 7.46× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,778.3 | 506.0 | 7.47× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,752.8 | 501.2 | 7.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,539.9 | 3,530.0 | 7.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,985.0 | 3,580.0 | 7.54× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 208,353.1 | 27,512.0 | 7.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,965.0 | 3,560.0 | 7.57× faster |
| Arguments: interp period | 8 elements | 5,807.5 | 765.5 | 7.59× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,952.2 | 257.0 | 7.60× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,086.9 | 25,782.2 | 7.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,235.2 | 162.3 | 7.61× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 348,576.4 | 45,672.2 | 7.63× faster |
| argmin | 3 elements | 814.7 | 106.8 | 7.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,904.7 | 30,441.0 | 7.68× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 830.5 | 108.0 | 7.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,281.6 | 426.6 | 7.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 500.0 | 7.70× faster |
| zeros like | 3 elements | 695.5 | 90.2 | 7.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,609.1 | 25,626.7 | 7.71× faster |
| logical and: int64 / int scalar | 576 elements | 1,277.5 | 164.7 | 7.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 375,763.7 | 48,444.2 | 7.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 529,598.6 | 68,091.0 | 7.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,811.6 | 26,690.5 | 7.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,435.0 | 3,510.0 | 7.82× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,605.0 | 3,530.0 | 7.82× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 377,333.2 | 48,218.5 | 7.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 490.6 | 62.5 | 7.85× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,435.9 | 25,892.7 | 7.90× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,275.5 | 161.3 | 7.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,495.0 | 3,600.0 | 7.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 484.4 | 60.9 | 7.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,486.4 | 29,602.5 | 7.95× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,304.8 | 164.0 | 7.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 349,657.4 | 43,895.7 | 7.97× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,500.0 | 7.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,737.1 | 25,652.2 | 7.98× faster |
| 2D vector squared distance | pre-existing rows | 624.3 | 78.2 | 7.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,440.2 | 180.3 | 7.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,301.5 | 162.5 | 8.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,727.1 | 25,807.5 | 8.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 488.3 | 60.9 | 8.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,421.5 | 176.6 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,573.3 | 443.0 | 8.07× faster |
| indices | 2 × 2 | 1,723.5 | 213.3 | 8.08× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,848.2 | 228.5 | 8.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 493.0 | 60.9 | 8.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,815.0 | 3,550.0 | 8.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 850.0 | 8.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 410.0 | 8.15× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,643.8 | 201.0 | 8.18× faster |
| Output reuse: amax | 8 × 3, float64 | 1,368.5 | 167.2 | 8.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,234.2 | 149.0 | 8.28× faster |
| Output reuse: round | 8 × 3, float64 | 689.5 | 82.8 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 641.4 | 76.8 | 8.36× faster |
| ptp | 3 elements | 1,427.5 | 170.2 | 8.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,100.0 | 1,680.0 | 8.39× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 512.5 | 60.9 | 8.41× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 500.0 | 59.4 | 8.42× faster |
| cumprod | 3 elements | 1,001.2 | 118.7 | 8.43× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 443.8 | 52.5 | 8.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 831.0 | 98.0 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,557.8 | 183.2 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,554.7 | 182.8 | 8.50× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 444.5 | 52.2 | 8.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 107,452.3 | 12,532.3 | 8.57× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,685.8 | 12,209.3 | 8.57× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,225.5 | 12,375.0 | 8.58× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,368.6 | 24,248.5 | 8.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,325.0 | 270.0 | 8.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 851.2 | 98.8 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,942.0 | 12,398.5 | 8.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 700.0 | 8.64× faster |
| interp.periodic | 3 elements | 5,766.2 | 665.8 | 8.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,449.3 | 23,656.0 | 8.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,170.0 | 8.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,343.7 | 154.3 | 8.71× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,851.4 | 22,629.7 | 8.74× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 198,410.8 | 22,663.7 | 8.75× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,453.4 | 22,302.0 | 8.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,389.9 | 23,434.7 | 8.76× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,544.0 | 175.8 | 8.79× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 107,264.8 | 12,204.3 | 8.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,617.0 | 182.8 | 8.85× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 108,390.8 | 12,216.0 | 8.87× faster |
| interp.unordered | 1,024 elements | 46,649.5 | 5,257.3 | 8.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,319.5 | 148.0 | 8.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,969.8 | 23,037.2 | 8.94× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,272.1 | 22,749.8 | 8.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,890.0 | 1,210.0 | 9.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,430.0 | 270.0 | 9.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,189.1 | 23,221.5 | 9.01× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,341.1 | 22,665.3 | 9.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 197,193.3 | 21,835.0 | 9.03× faster |
| squared distance | 3 elements | 690.5 | 76.3 | 9.05× faster |
| var | 1,024 elements | 5,629.3 | 617.8 | 9.11× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,218.0 | 21,520.0 | 9.12× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,670.0 | 5,006.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,299.5 | 800.0 | 9.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,145.0 | 1,110.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,706.3 | 22,545.7 | 9.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,817.8 | 21,305.2 | 9.19× faster |
| clip | 3 elements | 1,334.1 | 145.0 | 9.20× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,851.5 | 22,326.0 | 9.22× faster |
| squared length | 16,384 values, stepped bool | 5,106.8 | 553.0 | 9.23× faster |
| any | 1,024 elements | 1,372.2 | 148.3 | 9.26× faster |
| isposinf | 3 elements | 1,083.2 | 117.0 | 9.26× faster |
| roll | 1,024 elements | 4,652.5 | 502.0 | 9.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,535.1 | 22,166.0 | 9.27× faster |
| Output reuse: amin | 8 × 3, float64 | 1,333.7 | 143.8 | 9.28× faster |
| Output reuse: logical or | 8 × 3, float64 | 849.0 | 91.5 | 9.28× faster |
| mean | 1,024 elements | 1,898.5 | 203.7 | 9.32× faster |
| prod | 3 elements | 1,010.5 | 108.0 | 9.36× faster |
| std | 1,024 elements | 6,143.3 | 655.7 | 9.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,853.0 | 197.5 | 9.38× faster |
| cross | 1,024 × 3 | 17,054.5 | 1,814.6 | 9.40× faster |
| Output reuse: any | 8 × 3, float64 | 1,331.0 | 141.0 | 9.44× faster |
| Output reuse: all | 8 × 3, float64 | 1,337.2 | 141.5 | 9.45× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,216.5 | 128.5 | 9.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,758.4 | 19,823.2 | 9.52× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,341.6 | 19,529.2 | 9.54× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,190.1 | 19,500.0 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 2D vector length (norm) | pre-existing rows | 765.9 | 79.2 | 9.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,392.0 | 144.0 | 9.67× faster |
| 3D vector length (norm) | pre-existing rows | 766.8 | 79.3 | 9.67× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,183.1 | 19,076.0 | 9.71× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,017.0 | 104.0 | 9.78× faster |
| amax | 3 elements | 953.4 | 97.4 | 9.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 699.9 | 9.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,812.7 | 183.3 | 9.89× faster |
| amin | 3 elements | 953.7 | 95.6 | 9.97× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,779.7 | 177.8 | 10.01× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,176.5 | 116.8 | 10.08× faster |
| linalg.norm | 3 elements | 817.8 | 80.8 | 10.12× faster |
| sum | 3 elements | 957.5 | 94.1 | 10.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,987.2 | 21,456.0 | 10.25× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,152.7 | 592.7 | 10.38× faster |
| distance | 3 elements | 1,092.2 | 104.9 | 10.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,365.2 | 23,906.2 | 10.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,184.0 | 208.6 | 10.47× faster |
| 3D vector distance | pre-existing rows | 1,085.0 | 103.6 | 10.47× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,511.4 | 21,024.0 | 10.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,920.0 | 850.0 | 10.49× faster |
| 2D vector distance | pre-existing rows | 1,096.6 | 104.5 | 10.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,867.5 | 1,977.0 | 10.56× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,759.7 | 163.8 | 10.75× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,627.2 | 244.0 | 10.77× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,585.9 | 18,008.2 | 10.81× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 191,072.1 | 17,581.0 | 10.87× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.0 | 75.0 | 10.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 253,001.2 | 23,176.0 | 10.92× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,992.3 | 17,434.5 | 10.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,111.8 | 101.2 | 10.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,892.8 | 171.8 | 11.02× faster |
| fabs | 1,024 elements | 2,233.2 | 202.0 | 11.06× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,360.3 | 122.2 | 11.13× faster |
| Output reuse: any | 512 × 3, float64 | 5,258.2 | 470.2 | 11.18× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,399.3 | 16,895.5 | 11.21× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,130.0 | 190.0 | 11.21× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,696.5 | 151.0 | 11.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,030.7 | 179.5 | 11.31× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 184,205.4 | 16,253.2 | 11.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,781.4 | 17,465.7 | 11.38× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,197.1 | 16,471.5 | 11.43× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 191,345.3 | 16,669.0 | 11.48× faster |
| Output reuse: all | 512 × 3, float64 | 6,386.0 | 555.8 | 11.49× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,959.0 | 1,648.8 | 11.50× faster |
| linalg.det | 3 × 3 | 1,588.7 | 137.8 | 11.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,202.7 | 104.2 | 11.54× faster |
| determinant | 3 × 3 | 1,514.0 | 130.2 | 11.63× faster |
| mean | 3 elements | 1,691.7 | 141.0 | 12.00× faster |
| all | 3 elements | 1,210.1 | 98.8 | 12.24× faster |
| random.randint | 3 elements | 2,777.5 | 226.5 | 12.26× faster |
| linspace | 3 elements | 2,504.8 | 203.7 | 12.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 600.0 | 12.33× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,103.4 | 19,146.0 | 12.44× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 236,077.0 | 18,900.2 | 12.49× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,424.2 | 7,717.7 | 12.49× faster |
| nansum | 1,024 elements, finite/NaN | 4,438.0 | 354.5 | 12.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,850.7 | 19,045.2 | 12.54× faster |
| 2D vector normalization | pre-existing rows | 1,200.8 | 95.6 | 12.56× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,408.7 | 111.8 | 12.61× faster |
| 3D vector normalization | pre-existing rows | 1,199.2 | 93.9 | 12.77× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 116,619.0 | 9,113.5 | 12.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,558.5 | 18,057.5 | 12.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,685.1 | 209.4 | 12.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.8 | 159.8 | 12.98× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,019.2 | 154.9 | 13.03× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,290.0 | 174.0 | 13.16× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.7 | 143.5 | 13.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,441.0 | 108.3 | 13.31× faster |
| unique: return counts | 8 elements | 5,350.0 | 400.0 | 13.37× faster |
| argwhere | 3 elements | 1,658.9 | 123.6 | 13.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,455.0 | 2,120.0 | 13.42× faster |
| normalize | 3 elements | 1,194.0 | 88.8 | 13.44× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,030.5 | 76.0 | 13.56× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,875.0 | 2,190.0 | 13.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,576.2 | 188.7 | 13.65× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,322.6 | 13,271.0 | 13.74× faster |
| Output reuse: mean | 8 × 3, float64 | 2,239.8 | 161.2 | 13.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,380.5 | 170.3 | 13.98× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,305.6 | 13,951.0 | 14.07× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,989.7 | 14,479.7 | 14.09× faster |
| tile | 3 elements | 1,994.0 | 141.2 | 14.12× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,453.8 | 12,744.2 | 14.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,528.2 | 14,617.5 | 14.20× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,360.8 | 12,905.7 | 14.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,250.4 | 13,736.0 | 14.29× faster |
| Output reuse: var | 8 × 3, float64 | 5,676.5 | 394.0 | 14.41× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,385.0 | 580.0 | 14.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,773.7 | 537.0 | 14.48× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 184,299.3 | 12,641.7 | 14.58× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,009.7 | 14,468.5 | 14.58× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,921.8 | 13,459.5 | 14.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,367.6 | 161.7 | 14.64× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,218.5 | 3,970.2 | 14.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,576.8 | 13,472.7 | 14.66× faster |
| random.seed | seed value | 1,389.5 | 94.7 | 14.66× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,270.0 | 630.0 | 14.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,139.5 | 14,245.0 | 14.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,440.0 | 2,130.0 | 14.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,510.3 | 13,014.3 | 14.79× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,301.8 | 13,168.8 | 14.83× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,032.8 | 13,393.5 | 14.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,224.9 | 2,090.0 | 14.94× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,008.8 | 13,124.0 | 15.01× faster |
| Array protocol: contains | 3 int64 elements | 1,034.9 | 68.2 | 15.18× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,641.1 | 12,226.0 | 15.18× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,803.1 | 12,289.7 | 15.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 223,389.2 | 14,357.5 | 15.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,189.5 | 204.2 | 15.62× faster |
| Output reuse: std | 8 × 3, float64 | 5,774.5 | 368.7 | 15.66× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,198.0 | 11,792.8 | 15.70× faster |
| nanmin | 3 elements, finite/NaN | 1,750.0 | 111.2 | 15.73× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,843.0 | 12,065.3 | 15.73× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,470.0 | 1,745.0 | 15.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,294.0 | 11,782.8 | 15.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,119.9 | 11,919.0 | 15.95× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 225,350.2 | 14,062.5 | 16.02× faster |
| Arguments: unique equal nan | 8 elements | 5,289.7 | 329.0 | 16.08× faster |
| linspace: array endpoints, axis=1 | 512 samples | 17,845.0 | 1,105.0 | 16.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,175.0 | 11,450.5 | 16.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,132.9 | 11,507.7 | 16.17× faster |
| nanmax | 3 elements, finite/NaN | 1,873.3 | 115.5 | 16.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 185,582.5 | 11,389.5 | 16.29× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,316.0 | 11,459.0 | 16.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,753.7 | 107.0 | 16.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,385.2 | 328.5 | 16.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,115.0 | 1,710.0 | 16.44× faster |
| roll | 3 elements | 5,091.0 | 307.8 | 16.54× faster |
| sum | 128 values, packed bool | 1,446.0 | 87.3 | 16.57× faster |
| Arguments: var correction | 8 × 3, float64 | 5,369.7 | 321.7 | 16.69× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,873.8 | 170.8 | 16.83× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,880.0 | 1,630.0 | 17.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,645.0 | 1,670.0 | 17.15× faster |
| Arguments: unique options | 8 elements | 9,099.0 | 528.5 | 17.22× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 232,366.5 | 13,292.0 | 17.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,623.2 | 149.5 | 17.55× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,340.0 | 1,480.0 | 17.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,646.5 | 302.7 | 18.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,760.0 | 1,390.0 | 19.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,607.0 | 10,408.5 | 19.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,680.0 | 1,375.0 | 19.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,810.0 | 1,370.0 | 19.57× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 286.2 | 19.67× faster |
| unique | 1,024 elements | 8,409.1 | 426.0 | 19.74× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,632.2 | 278.5 | 20.22× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,947.2 | 194.0 | 20.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,136.8 | 10,228.5 | 20.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,482.7 | 267.0 | 20.53× faster |
| unique: return counts | 512 elements | 7,575.0 | 360.0 | 21.04× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,006.7 | 612.8 | 21.23× faster |
| nansum | 3 elements, finite/NaN | 2,334.7 | 109.7 | 21.27× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,784.3 | 172.5 | 21.94× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,725.5 | 492.7 | 23.80× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,101.8 | 487.3 | 24.84× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,028.3 | 960.0 | 25.03× faster |
| coplanar: integer points | 576 elements | 21,056.0 | 807.8 | 26.07× faster |
| unique | 3 elements | 5,000.0 | 186.8 | 26.77× faster |
| unique: axis=0, return index | 8 × 2 | 16,645.0 | 540.0 | 30.82× faster |
| unique: axis=0, return counts | 512 × 2 | 142,289.9 | 4,550.0 | 31.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,514.9 | 5,940.0 | 31.57× faster |
| sum | 16,384 values, packed bool | 8,394.5 | 259.7 | 32.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,355.0 | 720.0 | 32.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,524.9 | 4,760.0 | 32.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,009.2 | 580.0 | 34.50× faster |
| isclose | 3 elements | 8,702.5 | 249.8 | 34.84× faster |
| std | 3 elements | 5,480.0 | 156.0 | 35.13× faster |
| unique: axis=0, return counts | 8 × 2 | 19,245.0 | 540.0 | 35.64× faster |
| unique: axis=0, return index | 512 × 2 | 147,444.9 | 4,105.0 | 35.92× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,957.3 | 1,825.0 | 38.88× faster |
| var | 3 elements | 5,181.5 | 123.0 | 42.13× faster |
| allclose | 3 elements | 10,026.2 | 154.8 | 64.79× faster |
| Output reuse: ptp | 512 × 3, float64 | 60,473.2 | 861.5 | 70.20× faster |
| cross | 3 elements | 11,111.0 | 93.8 | 118.39× faster |
| Array protocol: repr | 3 int64 elements | 13,130.3 | 109.9 | 119.44× faster |
| 3D vector cross product | pre-existing rows | 11,187.0 | 92.8 | 120.59× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,897.7 | 162.0 | 135.17× faster |
| coplanar | 4 points | 13,514.3 | 53.0 | 254.99× faster |
| coplanar | 1,024 points | 744,162.1 | 1,016.8 | 731.90× faster |
| get vector math | Python setting | — | 57.5 | — |
| set vector math | Python setting | — | 59.4 | — |
| vector math | Python setting | — | 981.7 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
