"""Generate and solve steady heat conduction problems for a batch of rods."""

import argparse
from importlib import import_module


def make_problem(points, rods, xp):
    """Generate conductivities, heat sources, and endpoint temperatures."""
    x = xp.linspace(0.0, 1.0, points)
    rod = xp.linspace(0.0, 1.0, rods)
    faces = 0.5 * (x[:-1] + x[1:])

    # Each rod has two materials and a localized heat source.
    interface = 0.35 + 0.30 * rod
    conductivity = xp.where(faces[:, None] < interface, 1.5 + 0.5 * rod, 2.5 + rod)
    offset = x[1:-1, None] - (0.55 + 0.1 * rod)
    source = 5.0 + 80.0 * xp.maximum(1.0 - 36.0 * offset * offset, 0.0)
    left = 20.0 + 5.0 * rod
    right = 40.0 - 5.0 * rod
    return 1.0 / (points - 1), conductivity, source, left, right


def solve_temperatures(step, conductivity, source, left, right, xp):
    """Solve the tridiagonal heat balance along all the rods together."""
    temperatures = xp.empty((len(conductivity) + 1, len(left)))
    temperatures[0] = left
    temperatures[-1] = right

    # Move the fixed endpoint contributions to the right-hand side.
    rhs = temperatures[1:-1]
    rhs[:] = source * (step * step)
    first, last = rhs[0], rhs[-1]
    first += conductivity[0] * left
    last += conductivity[-1] * right
    diagonal = conductivity[:-1] + conductivity[1:]

    # Eliminate one grid position at a time across the whole batch of rods.
    for i in range(1, len(rhs)):
        edge = conductivity[i]
        factor = edge / diagonal[i - 1]
        pivot, row = diagonal[i], rhs[i]
        pivot -= factor * edge
        row += factor * rhs[i - 1]

    # Work back from the last interior position to recover temperatures.
    last /= diagonal[-1]
    for i in range(len(rhs) - 2, -1, -1):
        row = rhs[i]
        row += conductivity[i + 1] * rhs[i + 1]
        row /= diagonal[i]
    return temperatures


def main():
    """Generate the inputs and solve them with the selected array backend."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--points", type=int, default=257, help="grid points per rod")
    parser.add_argument("--rods", type=int, default=64, help="independent rods to solve")
    parser.add_argument("--backend", choices=("nvarray", "numpy"), default="nvarray")
    args = parser.parse_args()
    if args.points < 3 or args.rods < 1:
        parser.error("use at least three grid points and one rod")
    xp = import_module(args.backend)
    problem = make_problem(args.points, args.rods, xp)
    temperatures = solve_temperatures(*problem, xp)
    midpoint = temperatures[args.points // 2]
    coldest, warmest = midpoint.min(), midpoint.max()
    print(f"Solved {args.rods:,} rods with {args.points:,} points each.")
    print(f"Midpoint temperatures range from {coldest:.3f} to {warmest:.3f}.")


if __name__ == "__main__":
    main()
