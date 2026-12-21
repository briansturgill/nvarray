"""List full-benchmark rows below the agreed targets."""

import argparse
from pathlib import Path
import platform
import re
import statistics

ROOT = Path(__file__).resolve().parents[2]
HOST = re.sub(r'[^a-z0-9._-]+', '-', platform.node().lower()).strip('.-') or 'unknown-host'
PLATFORM_SUFFIX = f'{platform.machine().lower()}_{platform.system().lower()}'
REPORT_SUFFIX = f'{PLATFORM_SUFFIX}_{HOST}.md'
TARGET_REPORT = ROOT / 'AI Files' / f'BENCHMARK_TARGETS_{REPORT_SUFFIX}'
OUTPUT_REUSE_TARGET = 2.0
OUTPUT_REUSE_MISS = ' **Below 2.0×**'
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
TRIAGE_LIMIT = 2.0

TRIAGE_GROUPS = (
    ('Column-major elementwise', r'column-major (?:output|input)'),
    ('Broadcast elementwise', r'broadcast (?:output|row)'),
    ('Reversed-row elementwise', r'with reversed rows'),
    ('Reusable output', r'^output reuse:'),
    ('Predicates and comparisons', r'predicate|truth quer|array equal|allclose|isclose|isnan|isinf|isfinite|signbit|isposinf|isneginf|\bless\b|\bgreater\b|\bequal\b'),
    ('Indexing and assignment', r'index|indices|selection|gather|scatter|assignment|\btake\b|\bput\b'),
    ('Sorting, search and interpolation', r'\bsort\b|argsort|searchsorted|order queries|\bunique\b|\binterp\b|bincount'),
    ('Reductions and linear algebra', r'reduction|linalg|norm|matmul|inner|outer|vecdot|\bsum\b|\bmean\b|\bmin\b|\bmax\b|\bstd\b|\bprod\b|\barg(?:min|max)\b'),
    ('Assembly and shape', r'concatenate|stack|reshape|resize|transpose|\b(?:move|swap|expand) ?(?:axis|dims)\b|roll|ravel|flatten|split|repeat|tile|squeeze|broadcast'),
    ('Conversion and array protocol', r'asarray|ascontiguousarray|astype|frombuffer|fromiter|array protocol|tolist|tobytes|iterable|isscalar|\b(?:ndim|shape|size|float64|int64|intp|bool)\b'),
    ('Creation and copy', r'\barray\b|\bcopy\b|\bzeros\b|\bones\b|\bfull\b|\bempty\b|eye|identity|diag|arange|linspace|logspace|meshgrid|random'),
)


def rows(path):
    for line in path.read_text(encoding='utf-8-sig').splitlines():
        if not line.startswith('| '):
            continue
        cells = [
            cell.strip().replace(' **NumPy wins**', '').replace(OUTPUT_REUSE_MISS, '')
            for cell in line.split('|')[1:-1]
        ]
        if len(cells) != 5:
            continue
        try:
            numpy_ns, native_ns = (float(cell.replace(',', '')) for cell in cells[2:4])
        except ValueError:
            continue
        if numpy_ns <= 0 or native_ns <= 0:
            continue
        yield cells[0], cells[1], numpy_ns, native_ns


def is_output_reuse(operation):
    """Recognize current and historical preallocated-output report labels."""
    name = operation.lower().replace('_', ' ')
    return (
        name.startswith('output reuse: ')
        or name.endswith(' with broadcast output')
        or name in ('sin out', 'sqrt out')
        or name.startswith(('sum method:', 'sum function:', 'mean method:', 'mean function:'))
        and name.endswith('out')
        or name in (
            'arguments: fmax zero out', 'arguments: fmin zero out',
            'arguments: add casting unsafe', 'arguments: add output broadcast',
            'arguments: divmod partial out',
        )
    )


def target(operation, inputs, *, windows_intel=False):
    normalized = operation.lower().replace('_', ' ')
    if is_output_reuse(operation):
        return OUTPUT_REUSE_TARGET, '≥2.0× faster'
    if normalized in ('empty', 'empty like') or normalized.startswith('arguments: empty like shape'):
        return 1 / 1.05, 'empty allocation: ≤1.05× slower'
    if normalized == 'array protocol: len' or 'tobytes' in normalized or 'tolist' in normalized:
        return 1., 'parity'
    count = re.fullmatch(r'([0-9,]+) elements', inputs)
    if normalized in SMALL_CREATORS and count and int(count[1].replace(',', '')) <= 3:
        return 1 / 1.05, 'small creation: ≤1.05× slower'
    if windows_intel:
        name = normalized.removeprefix('output reuse: ').removeprefix('2d ')
        name = name.removesuffix(' with broadcast output').removesuffix(' with broadcast row').removesuffix(' finite-domain').removesuffix(' out')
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


def triage_ignored(operation, inputs, scalar_default):
    name = operation.lower().replace('_', ' ')
    if name in ('empty', 'nvarray', 'array protocol: len', 'pickle', 'array protocol: pickle'):
        return True
    if re.match(r'^(?:(?:array method|arguments): )?astype\b', name):
        return True
    name = re.sub(r'^(?:(?:output reuse|column-major output): |[234]d )+', '', name)
    name = re.sub(r' (?:finite-domain|with broadcast (?:output|row)|out)$', '', name)
    if name in ('power', 'pow', 'float power') and 'int64' in inputs and 'float64' not in inputs:
        return False
    return scalar_default and name in WINDOWS_INTEL_TRANSCENDENTALS


def triage_report(source, repeats=()):
    modes = {
        'Transcendental math: **scalar default**' in path.read_text(encoding='utf-8-sig')
        for path in repeats or (source,)
    }
    if len(modes) != 1:
        raise ValueError('Repeated reports must use the same transcendental math mode')
    scalar_default = modes.pop()
    groups = {}
    below = ignored = 0
    measured = aggregate_rows(repeats) if repeats else rows(source)
    for operation, inputs, numpy_ns, native_ns in measured:
        ratio = numpy_ns / native_ns
        if ratio >= TRIAGE_LIMIT:
            continue
        below += 1
        if triage_ignored(operation, inputs, scalar_default):
            ignored += 1
            continue
        description = operation.lower().replace('_', ' ')
        group = next((
            title for title, pattern in TRIAGE_GROUPS
            if re.search(pattern, description)
            or (title == 'Column-major elementwise' and 'column-major input and output' in inputs)
        ), 'Other elementwise and scalar operations')
        groups.setdefault(group, []).append((ratio, operation, inputs, numpy_ns, native_ns))
    ranked = sorted(groups.items(), key=lambda item: (-len(item[1]), item[0]))
    lines = [
        f'# Benchmark triage below {TRIAGE_LIMIT:.1f}× NumPy', '',
        f'{below - ignored} cases to review out of {below} below the cutoff. '
        f'The performance triage ignore list covers {ignored}.', '',
        '| Group | Cases | Worst NumPy / nvarray ratio |',
        '| --- | ---: | ---: |',
    ]
    for name, cases in ranked:
        lines.append(f'| {name} | {len(cases)} | {min(cases)[0]:.3f}× |')
    for name, cases in ranked:
        lines.extend(['', f'## {name}', '',
                      '| Operation | Inputs | NumPy (ns) | nvarray (ns) | NumPy / nvarray |',
                      '| --- | --- | ---: | ---: | ---: |'])
        for ratio, operation, inputs, numpy_ns, native_ns in sorted(cases):
            lines.append(f'| {operation} | {inputs} | {numpy_ns:,.1f} | {native_ns:,.1f} | {ratio:.3f}× |')
    return '\n'.join(lines) + '\n'


def report(source, repeats=()):
    platforms = set()
    run_details = ''
    for path in repeats or (source,):
        with path.open(encoding='utf-8-sig') as file:
            header = file.readline().strip().lower()
            platforms.add(header.endswith(('(amd64, windows)', '(x86_64, windows)')))
            if not repeats:
                file.readline()
                details = file.readline().strip()
                if details.startswith('**Run started** '):
                    run_details = details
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
        'Output reuse requires at least 2.0× NumPy. '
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
    elif run_details:
        lines[4:4] = [run_details, '']
    for _, operation, inputs, ratio, label in results:
        lines.append(f'| {operation} | {inputs} | {ratio:.3f}× | {label} |')
    return '\n'.join(lines) + '\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true', help='Write the host-specific benchmark target report.')
    parser.add_argument('--reports', nargs='+', type=Path, help='Combine repeated full reports using per-backend medians.')
    parser.add_argument('--output', type=Path, help='Write the report to this path.')
    parser.add_argument('--triage', action='store_true', help='Group all comparisons below 2.0× NumPy for optimization.')
    args = parser.parse_args()
    source = ROOT / 'benchmarks' / f'CURRENT_BENCHMARK_{REPORT_SUFFIX}'
    if not args.reports and not source.is_file():
        parser.error(f'{source.name} is missing. Run the full benchmark or supply --reports.')
    text = (triage_report if args.triage else report)(source, args.reports or ())
    if args.write or args.output:
        output = args.output or (TARGET_REPORT.with_name(f'BENCHMARK_TRIAGE_{REPORT_SUFFIX}') if args.triage else TARGET_REPORT)
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(text, encoding='utf-8')
        print(text.splitlines()[2])
    else:
        print(text, end='')


if __name__ == '__main__':
    main()
