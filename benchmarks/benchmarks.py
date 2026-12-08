"""NumPy and SciPy linear algebra benchmarks.

Each benchmark runs at three fixed problem sizes. For every size, `timeit.autorange`
calibrates the number of calls per sample so that one sample takes at least `--target`
seconds, and `--repeat` samples are taken. Reported times are per call, so they are
comparable across machines and runs regardless of the calibrated loop counts.

Requires Python >= 3.15 (for the `target_time` argument of `autorange`).
"""

import argparse
import contextlib
import inspect
import json
import platform
import sys
from pathlib import Path
from timeit import Timer

import numpy as np

try:
    import scipy.linalg
except ImportError:
    scipy = None

try:
    import threadpoolctl
except ImportError:
    threadpoolctl = None

LABELS = ('sml', 'med', 'lrg')
fmt = '{name:<16}: min {min}  median {median}  sd {sd}  ({number:5d} loops x {repeat})'


def fmt_time(t):
    """Format a duration in seconds with a fixed width and a suitable unit."""
    for unit, scale in (('s ', 1), ('ms', 1e-3), ('us', 1e-6)):
        if t >= scale:
            return f'{t / scale:7.2f} {unit}'
    return f'{t * 1e9:7.2f} ns'


class Benchmark:
    requires_scipy = False

    def run(self, results, target, repeat):
        for size, lbl in zip(self.sizes, LABELS, strict=True):
            self.setup(size)

            # The calibration runs double as warm-up (thread pool start-up, allocations):
            # their timings are discarded, so all samples below are taken warm.
            timer = Timer(self.time_it)
            number, _ = timer.autorange(target_time=target)
            samples = [t / number for t in timer.repeat(repeat=repeat, number=number)]

            name = self.__class__.__name__ + f'({lbl})'
            results[name] = {'size': size, 'number': number, 'samples': samples}
            print(
                fmt.format(
                    name=name,
                    min=fmt_time(min(samples)),
                    median=fmt_time(np.median(samples)),
                    sd=fmt_time(np.std(samples, ddof=1) if repeat > 1 else 0.0),
                    number=number,
                    repeat=repeat,
                ),
                flush=True,
            )


# Sizes target three regimes: small (fits in L1/L2, mostly single-threaded paths and
# per-call overhead), medium (fits in L3), and large (out of cache). Tall matrices are
# 4n x n. Fibonacci numbers avoid power-of-two sizes, which can cause cache aliasing.
#
# Most routines do the same work for any input of a given size. The eigenvalue, SVD and
# least-squares solvers do not: their divide-and-conquer steps skip work depending on the
# spectrum. Those benchmarks therefore use `data_matrix`, which mimics real data.


def data_matrix(rng, m, n):
    """Return an m x n matrix shaped like real data rather than uniform noise.

    Its singular values decay as a power law (a few directions dominate, as in typical
    data sets), and a random rotation orients them arbitrarily. Without the rotation, its
    covariance would be nearly diagonal, which lets the eigensolvers skip unrealistically
    much work.
    """
    scale = 1 / np.arange(1, n + 1)
    rotation, _ = np.linalg.qr(rng.standard_normal((n, n)))
    return (rng.standard_normal((m, n)) * scale) @ rotation


class Chol(Benchmark):
    """Cholesky factorization (potrf): Gaussian processes, Kalman filters."""

    sizes = (144, 610, 4181)

    def setup(self, k):
        rng = np.random.default_rng(1)
        tl = np.tri(k, k, -1)
        tl[tl > 0] = rng.random(k * (k - 1) // 2)
        self.x = tl + tl.T + (k - 1) * np.eye(k)

    def time_it(self):
        _ = np.linalg.cholesky(self.x)


class Det(Benchmark):
    """Log-determinant via LU (getrf): Gaussian log-likelihoods."""

    sizes = (89, 987, 4181)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))

    def time_it(self):
        _ = np.linalg.slogdet(self.x)


class Dot(Benchmark):
    """Square matrix product (gemm)."""

    sizes = (144, 610, 2584)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))
        self.y = rng.random((k, k))

    def time_it(self):
        _ = np.dot(self.x, self.y)


class Eig(Benchmark):
    """General (non-symmetric) eigendecomposition (geev)."""

    sizes = (55, 377, 1597)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))

    def time_it(self):
        _ = np.linalg.eig(self.x)


class Eigh(Benchmark):
    """Symmetric eigendecomposition (syevd): PCA, covariance and spectral methods."""

    sizes = (89, 610, 1597)

    def setup(self, k):
        # The sample covariance of a data set, as decomposed by PCA.
        rng = np.random.default_rng(1)
        x = data_matrix(rng, 4 * k, k)
        self.x = x.T @ x / (4 * k)

    def time_it(self):
        _ = np.linalg.eigh(self.x)


class Gram(Benchmark):
    """Gram matrix X.T @ X of a tall X (syrk): covariance, normal equations."""

    # (rows, columns)
    sizes = ((1000, 21), (10_000, 144), (50_000, 377))

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random(k)

    def time_it(self):
        # numpy detects the transposed operand and calls syrk instead of gemm.
        _ = self.x.T @ self.x


class Inv(Benchmark):
    """Matrix inverse (getrf + getri)."""

    sizes = (55, 610, 2584)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))

    def time_it(self):
        _ = np.linalg.inv(self.x)


class Lstsq(Benchmark):
    """Least squares on a tall matrix (gelsd): regression, as in scikit-learn."""

    sizes = (55, 377, 987)
    requires_scipy = True

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = data_matrix(rng, 4 * k, k)
        self.y = self.x @ rng.standard_normal(k) + rng.standard_normal(4 * k)

    def time_it(self):
        _ = scipy.linalg.lstsq(self.x, self.y)


class MatVec(Benchmark):
    """Matrix-vector product (gemv): iterative methods; memory-bandwidth bound."""

    sizes = (144, 987, 4181)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))
        self.y = rng.random(k)

    def time_it(self):
        _ = self.x @ self.y


class QR(Benchmark):
    """Reduced QR of a tall matrix (geqrf + orgqr): least squares."""

    sizes = (55, 377, 1597)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.standard_normal((4 * k, k))

    def time_it(self):
        _ = np.linalg.qr(self.x, mode='reduced')


class SVD(Benchmark):
    """Reduced SVD of a tall matrix (gesdd): PCA, pseudo-inverse."""

    sizes = (55, 377, 987)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = data_matrix(rng, 4 * k, k)

    def time_it(self):
        _ = np.linalg.svd(self.x, full_matrices=False)


class Solve(Benchmark):
    """Linear system (gesv)."""

    sizes = (89, 987, 4181)

    def setup(self, k):
        rng = np.random.default_rng(1)
        self.x = rng.random((k, k))
        self.y = rng.random((k, 1))

    def time_it(self):
        _ = np.linalg.solve(self.x, self.y)


class SolveBatch(Benchmark):
    """Stack of small linear systems (one gesv call each): vectorized numpy code."""

    # (number of systems, matrix size)
    sizes = ((10_000, 4), (2_000, 16), (500, 64))

    def setup(self, k):
        n, m = k
        rng = np.random.default_rng(1)
        # Diagonally dominant, so every system is well conditioned.
        self.x = rng.random((n, m, m)) + m * np.eye(m)
        self.y = rng.random((n, m, 1))

    def time_it(self):
        _ = np.linalg.solve(self.x, self.y)


def get_benchmarks():
    cls = inspect.getmembers(sys.modules[__name__], inspect.isclass)
    return [c for _, c in cls if issubclass(c, Benchmark) and c is not Benchmark]


def blas_name(module):
    try:
        return module.show_config(mode='dicts')['Build Dependencies']['blas']['name']
    except Exception:  # Metadata only: never fail the benchmark over it
        return None


def metadata(args):
    meta = {
        'python': sys.version,
        'platform': platform.platform(),
        'machine': platform.machine(),
        'processor': platform.processor(),
        'numpy': np.__version__,
        'numpy_blas': blas_name(np),
        'target': args.target,
        'repeat': args.repeat,
        'threads': args.threads,
    }
    if scipy is not None and not args.no_scipy:
        meta |= {'scipy': scipy.__version__, 'scipy_blas': blas_name(scipy)}
    if threadpoolctl is not None:
        # Records the thread count each library actually uses (after any --threads limit).
        meta['threadpools'] = threadpoolctl.threadpool_info()
    return meta


def parse_args():
    parser = argparse.ArgumentParser(description='Run NumPy and SciPy benchmarks')
    parser.add_argument(
        '-o', '--out-file', help='Write all samples and metadata as JSON'
    )
    parser.add_argument('--no-scipy', action='store_true', help='Skip SciPy benchmarks')
    parser.add_argument(
        '--target',
        type=float,
        default=0.2,
        help='Minimum duration of one sample in seconds',
    )
    parser.add_argument(
        '--repeat', type=int, default=7, help='Number of samples per benchmark'
    )
    parser.add_argument(
        '--threads',
        type=int,
        help='Limit BLAS/LAPACK/OpenMP thread pools to this many threads '
        "(default: the libraries' own defaults; requires threadpoolctl)",
    )
    args = parser.parse_args()
    if scipy is None and not args.no_scipy:
        parser.error('SciPy is not installed (use --no-scipy to skip its benchmarks)')
    if args.threads is not None:
        if args.threads < 1:
            parser.error('--threads must be at least 1')
        if threadpoolctl is None:
            parser.error('--threads requires threadpoolctl to be installed')
    return args


def main():
    if sys.version_info < (3, 15):
        sys.exit('benchmarks.py requires Python >= 3.15')

    args = parse_args()

    # Environment variables like MKL_NUM_THREADS would be too late here (numpy, and with
    # it the BLAS library, is already loaded), so limit the thread pools at runtime.
    limits = (
        threadpoolctl.threadpool_limits(limits=args.threads)
        if args.threads is not None
        else contextlib.nullcontext()
    )
    with limits:
        results = {}
        for b in get_benchmarks():
            if b.requires_scipy and args.no_scipy:
                continue
            b().run(results, target=args.target, repeat=args.repeat)
        meta = metadata(args)  # Inside the limits, to record the thread counts used

    # The geometric mean weights every benchmark equally, whatever its runtime. Its absolute
    # value has no meaning, but the ratio of two runs' geometric means is the geometric mean
    # of the per-benchmark ratios, so it summarizes runs of the same suite comparably.
    medians = [np.median(r['samples']) for r in results.values()]
    geomean = np.exp(np.mean(np.log(medians)))
    print(f'\nGeometric mean of medians: {fmt_time(geomean).strip()}')

    if args.out_file:
        out = {'meta': meta, 'results': results}
        Path(args.out_file).write_text(json.dumps(out, indent=2) + '\n')


if __name__ == '__main__':
    main()
