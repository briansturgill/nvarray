"""List full-benchmark rows below the agreed targets."""

import argparse
from pathlib import Path
import re
import statistics

ROOT = Path(__file__).resolve().parents[2]
TARGET_REPORT = ROOT / 'AI Files' / 'BENCHMARK_TARGETS.md'
SMALL_CREATORS = {
    'nvarray', 'array', 'asarray', 'ascontiguousarray', 'empty', 'zeros', 'ones', 'full',
    'empty like', 'zeros like', 'ones like', 'full like', 'arange', 'linspace',
    'logspace', 'copy',
}
WINDOWS_INTEL_TRANSCENDENTALS = {
    'sin', 'cos', 'tan', 'arcsin', 'arccos', 'arctan', 'arctan2',
    'sinh', 'cosh', 'tanh', 'arcsinh', 'arccosh', 'arctanh',
    'exp', 'exp2', 'expm1', 'log', 'log2', 'log10', 'log1p', 'logaddexp', 'logaddexp2',
    'pow', 'power', 'float power',
}


def rows(path):
    for line in path.read_text(encoding='utf-8-sig').splitlines():
        if not line.startswith('| '):
            continue
        cells = [cell.strip().replace(' **NumPy wins**', '') for cell in line.split('|')[1:-1]]
        if len(cells) != 5:
            continue
        try:
            numpy_ns, native_ns = (float(cell.replace(',', '')) for cell in cells[2:4])
        except ValueError:
            continue
        if numpy_ns <= 0 or native_ns <= 0:
            continue
        yield cells[0], cells[1], numpy_ns, native_ns


def target(operation, inputs, *, windows_intel=False):
    normalized = operation.lower().replace('_', ' ')
    if normalized in ('empty', 'empty like') or normalized.startswith('arguments: empty like shape'):
        return 1 / 1.05, 'empty allocation: ≤1.05× slower'
    if normalized == 'array protocol: len' or 'tobytes' in normalized or 'tolist' in normalized:
        return 1., 'parity'
    count = re.fullmatch(r'([0-9,]+) elements', inputs)
    if normalized in SMALL_CREATORS and count and int(count[1].replace(',', '')) <= 3:
        return 1 / 1.05, 'small creation: ≤1.05× slower'
    if windows_intel:
        name = normalized.removeprefix('output reuse: ').removeprefix('2d ')
        name = name.removesuffix(' with broadcast output').removesuffix(' finite-domain').removesuffix(' out')
        if name in WINDOWS_INTEL_TRANSCENDENTALS and not (
            name in ('pow', 'power') and 'int64/int64' in inputs
        ):
            return 1.25, '≥1.25× faster'
    return 1.2, '≥1.2× faster'


def aggregate_rows(sources):
    batches = []
    for source in sources:
        measured = list(rows(source))
        batch = {(operation, inputs): (numpy_ns, native_ns)
                 for operation, inputs, numpy_ns, native_ns in measured}
        if len(batch) != len(measured):
            raise ValueError(f'Duplicate comparison keys in {source}')
        if batches and batch.keys() != batches[0].keys():
            raise ValueError('Repeated reports must contain identical comparison cases')
        batches.append(batch)
    for operation, inputs in batches[0]:
        key = operation, inputs
        yield operation, inputs, statistics.median(b[key][0] for b in batches), statistics.median(b[key][1] for b in batches)


def report(source, repeats=()):
    platforms = set()
    for path in repeats or (source,):
        with path.open(encoding='utf-8-sig') as file:
            header = file.readline().strip().lower()
            platforms.add(header.endswith(('(amd64, windows)', '(x86_64, windows)')))
    if len(platforms) != 1:
        raise ValueError('Repeated reports must use the same benchmark target policy')
    windows_intel = platforms.pop()
    results = []
    total = 0
    measured = aggregate_rows(repeats) if repeats else rows(source)
    for operation, inputs, numpy_ns, native_ns in measured:
        total += 1
        threshold, label = target(operation, inputs, windows_intel=windows_intel)
        ratio = numpy_ns / native_ns
        if ratio + 1e-12 < threshold:
            results.append((ratio / threshold, operation, inputs, ratio, label))
    results.sort()
    lines = [
        '# Benchmark target status', '',
        f'{total - len(results)}/{total} comparisons meet their target in the current full run.', '',
        'Normal target: at least 1.2× NumPy. '
        + ('On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and '
           'floating-point power operations must reach at least 1.25× NumPy. ' if windows_intel else '')
        + 'Byte/list exports and array len() target parity. '
        'Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. '
        'Other small cases retain the normal target; no additional exceptions are inferred.', '',
        'This is a per-case snapshot. Submicrosecond timings vary between runs; '
        'a NumPy win count alone does not show whether each target is met.', '',
        '| Operation | Inputs | NumPy/native ratio | Target |',
        '| --- | --- | ---: | --- |',
    ]
    if repeats:
        lines[2] = lines[2].replace('in the current full run', f'across {len(repeats)} supplied full runs')
        lines.insert(4, 'Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.\n')
    for _, operation, inputs, ratio, label in results:
        lines.append(f'| {operation} | {inputs} | {ratio:.3f}× | {label} |')
    return '\n'.join(lines) + '\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true', help='Write AI Files/BENCHMARK_TARGETS.md.')
    parser.add_argument('--reports', nargs='+', type=Path, help='Combine repeated full reports using per-backend medians.')
    parser.add_argument('--output', type=Path, help='Write the report to this path.')
    args = parser.parse_args()
    text = report(ROOT / 'benchmarks' / 'CURRENT_BENCHMARK_aarch64_linux.md', args.reports or ())
    if args.write or args.output:
        output = args.output or TARGET_REPORT
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(text, encoding='utf-8')
        print(text.splitlines()[2])
    else:
        print(text, end='')


if __name__ == '__main__':
    main()
