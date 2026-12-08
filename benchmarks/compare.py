#!/usr/bin/env python
"""Summarize benchmark logs as a markdown table.

Usage: compare.py LOG_DIR

LOG_DIR holds the stdout of benchmarks.py runs, named `<label>-<round>.txt` (e.g.
`mkl-1.txt`, `pypi-2.txt`). For each label, the best time across rounds is reported.
The first label (in order of appearance after sorting) is the baseline for the ratios.

Only uses the standard library.
"""

import re
import sys
from collections import defaultdict
from pathlib import Path

LINE = re.compile(r'^(?P<name>\S+)\s*:\s*(?P<time>[\d.]+)s')
LABELS = ('mkl', 'pypi')  # preferred column order; unknown labels follow


def parse(path):
    results = {}
    for line in path.read_text().splitlines():
        if m := LINE.match(line):
            results[m['name']] = float(m['time'])
    return results


def main(log_dir):
    best = defaultdict(dict)
    for path in sorted(Path(log_dir).glob('*-*.txt')):
        label = path.stem.rsplit('-', 1)[0]
        for name, time in parse(path).items():
            best[label][name] = min(time, best[label].get(name, float('inf')))

    labels = [lbl for lbl in LABELS if lbl in best]
    labels += sorted(set(best) - set(labels))
    if len(labels) < 2:  # noqa: PLR2004
        sys.exit(f'Need logs for at least two labels in {log_dir}, found {labels}')

    base, others = labels[0], labels[1:]
    # Only compare benchmarks every label ran, so that totals cover the same work.
    names = [n for n in best[base] if all(n in best[lbl] for lbl in labels)]

    header = ['Benchmark', *labels, *(f'{o}/{base}' for o in others)]
    print('| ' + ' | '.join(header) + ' |')
    print('|' + '---|' * len(header))

    def row(name, times):
        cells = [name, *(f'{times[lbl]:.4f}s' for lbl in labels)]
        cells += [f'{times[o] / times[base]:.2f}x' for o in others]
        print('| ' + ' | '.join(cells) + ' |')

    for name in names:
        row(name, {lbl: best[lbl][name] for lbl in labels})

    row('**Total**', {lbl: sum(best[lbl][n] for n in names) for lbl in labels})


if __name__ == '__main__':
    if len(sys.argv) != 2:  # noqa: PLR2004
        sys.exit(__doc__)
    main(sys.argv[1])
