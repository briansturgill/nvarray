# `argwhere`: before and after branchless writing

These examples come from the former `nvarray.pyx` and show the fast path
for contiguous one-dimensional float arrays. The current implementation is in
[`nvarray/_search.pxi`](../nvarray/_search.pxi).

## Before

```cython
if size and a._ndim == 1 and contiguous and a._storage.kind == FLOAT:
    source = <double *>a._storage.data + a._offset
    for i in range(size):
        count += source[i] != 0
    result = _new_array((count, 1), INT, False)
    target = <int64_t *>result._storage.data
    for i in range(size):
        if source[i] != 0:
            target[row] = i
            row += 1
    return result
```

## After

```cython
if size and a._ndim == 1 and contiguous and a._storage.kind == FLOAT:
    source = <double *>a._storage.data + a._offset
    for i in range(size):
        count += source[i] != 0
    result = _new_array((count, 1), INT, False)
    target = <int64_t *>result._storage.data
    for i in range(size):
        if row == count:
            break
        # Zeros overwrite the slot until the next nonzero fills it.
        target[row] = i
        row += source[i] != 0
    return result
```

## Timing

For 10,000 floats, half zero and half one:

| Pattern | nvarray before | nvarray after | NumPy |
|---|---:|---:|---:|
| Grouped | 8.74 µs | 7.59 µs | 22.55 µs |
| Alternating | 11.89 µs | 7.67 µs | 19.90 µs |
| Shuffled | 28.71 µs | 7.59 µs | 45.49 µs |

Measurements are medians from separate runs.
