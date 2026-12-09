#!/usr/bin/env python
"""Compare benchmark results as a markdown table.

Usage: compare.py RESULTS_DIR

RESULTS_DIR holds the JSON output of `benchmarks.py -o`, named `<label>-<round>.json` (e.g.
`mkl-1.json`, `pypi-2.json`). Samples from all rounds of a label are pooled. The first
label is the baseline: ratios are `<other> / <baseline>` of the median times per call, so
values above 1 mean the baseline is faster.

The noise column is the larger coefficient of variation (sd / mean) of the two labels. Ratios
within a few times the noise of 1 are not meaningful.

The table ends with the geometric mean of the ratios over all benchmarks, and over each group
of benchmarks (see GROUPS).

Only uses the standard library.
"""

import json
import math
import statistics
import sys
from collections import defaultdict
from pathlib import Path

LABELS = ('mkl', 'pypi')  # preferred column order; unknown labels follow

GROUPS = {
    'Decompositions': ('Eig', 'Eigh', 'Lstsq', 'QR', 'SVD'),
    'Solvers': ('Chol', 'Det', 'Inv', 'Solve', 'SolveBatch'),
    'Products': ('Dot', 'Gram', 'MatVec'),
}


def fmt_time(t):
    for unit, scale in (('s', 1), ('ms', 1e-3), ('us', 1e-6)):
        if t >= scale:
            return f'{t / scale:.2f} {unit}'
    return f'{t * 1e9:.2f} ns'


def cv(samples):
    return (
        statistics.stdev(samples) / statistics.fmean(samples) if len(samples) > 1 else 0
    )


def group(name):
    """Return the group of a benchmark name like `Chol(sml)`, or None."""
    cls = name.split('(', 1)[0]
    return next((g for g, members in GROUPS.items() if cls in members), None)


def geomean_row(title, log_ratios, labels, others):
    """Format a table row with the geometric mean of each label's ratios."""
    cells = [f'**{title}**', *([''] * len(labels))]
    cells += [f'**{math.exp(statistics.fmean(log_ratios[o])):.2f}x**' for o in others]
    return '| ' + ' | '.join([*cells, '']) + ' |'


def main(results_dir):
    samples = defaultdict(lambda: defaultdict(list))  # label -> benchmark -> samples
    for path in sorted(Path(results_dir).glob('*-*.json')):
        label = path.stem.rsplit('-', 1)[0]
        for name, result in json.loads(path.read_text())['results'].items():
            samples[label][name] += result['samples']

    labels = [lbl for lbl in LABELS if lbl in samples]
    labels += sorted(set(samples) - set(labels))
    if len(labels) < 2:  # noqa: PLR2004
        sys.exit(
            f'Need results for at least two labels in {results_dir}, found {labels}'
        )

    base, others = labels[0], labels[1:]
    # Only compare benchmarks every label ran.
    names = [n for n in samples[base] if all(n in samples[lbl] for lbl in labels)]

    header = ['Benchmark', *labels, *(f'{o}/{base}' for o in others), 'noise']
    print('| ' + ' | '.join(header) + ' |')
    print('|' + '---|' * len(header))

    log_ratios = defaultdict(list)  # label -> log ratios
    group_log_ratios = defaultdict(lambda: defaultdict(list))  # group -> label -> ...
    for name in names:
        median = {lbl: statistics.median(samples[lbl][name]) for lbl in labels}
        noise = max(cv(samples[lbl][name]) for lbl in labels)
        cells = [name, *(fmt_time(median[lbl]) for lbl in labels)]
        for o in others:
            ratio = median[o] / median[base]
            log_ratios[o].append(math.log(ratio))
            if (g := group(name)) is not None:
                group_log_ratios[g][o].append(math.log(ratio))
            cells.append(f'{ratio:.2f}x')
        cells.append(f'{noise:.0%}')
        print('| ' + ' | '.join(cells) + ' |')

    # Geometric mean of the ratios: every benchmark counts equally, whatever its runtime.
    print(geomean_row('Geometric mean', log_ratios, labels, others))
    for g in GROUPS:
        if g in group_log_ratios:
            print(geomean_row(g, group_log_ratios[g], labels, others))


if __name__ == '__main__':
    if len(sys.argv) != 2:  # noqa: PLR2004
        sys.exit(__doc__)
    main(sys.argv[1])
