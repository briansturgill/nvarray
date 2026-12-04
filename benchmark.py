import math
import statistics
import time

import numpy as np
import nvarray as qa


COUNT = 100_000
REPEATS = 5
CENTER = (0.25, -0.5, 0.75)
HALF_SIZE = (1.0, 0.8, 0.6)


def box_array(module, points, center, half_size):
    q = module.abs(points - center) - half_size
    return module.linalg.norm(module.maximum(q, 0), axis=1) + module.minimum(
        module.amax(q, axis=1), 0
    )


def box_python(points):
    result = []
    for point in points:
        x = abs(point[0] - CENTER[0]) - HALF_SIZE[0]
        y = abs(point[1] - CENTER[1]) - HALF_SIZE[1]
        z = abs(point[2] - CENTER[2]) - HALF_SIZE[2]
        result.append(
            math.sqrt(max(x, 0) ** 2 + max(y, 0) ** 2 + max(z, 0) ** 2)
            + min(max(x, y, z), 0)
        )
    return result


def main():
    points = [
        (((i % 97) - 48) * 0.04, ((i % 89) - 44) * 0.05, ((i % 83) - 41) * 0.06)
        for i in range(COUNT)
    ]
    np_points, np_center, np_half = map(np.array, (points, CENTER, HALF_SIZE))
    qa_points, qa_center, qa_half = map(qa.array, (points, CENTER, HALF_SIZE))
    calls = {
        "NumPy": lambda: box_array(np, np_points, np_center, np_half),
        "nvarray": lambda: box_array(qa, qa_points, qa_center, qa_half),
        "Python": lambda: box_python(points),
    }
    expected = calls["NumPy"]()
    np.testing.assert_allclose(calls["nvarray"]().tolist(), expected, rtol=1e-12, atol=1e-12)
    np.testing.assert_allclose(calls["Python"](), expected, rtol=1e-12, atol=1e-12)
    print(f"Box SDF: {COUNT:,} points; median of {REPEATS} runs; input conversion excluded")
    for name, run in calls.items():
        timings = []
        for _ in range(REPEATS):
            start = time.perf_counter()
            run()
            timings.append(time.perf_counter() - start)
        print(f"{name:8} {statistics.median(timings):.6f} s")


if __name__ == "__main__":
    main()
