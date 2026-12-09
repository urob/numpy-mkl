# numpy-mkl

[![NumPy](https://img.shields.io/badge/NumPy-2.5.5-013243)](https://urob.github.io/numpy-mkl/numpy/)
[![SciPy](https://img.shields.io/badge/SciPy-1.18.1-8caae6)](https://urob.github.io/numpy-mkl/scipy/)
[![mkl-service](https://img.shields.io/badge/mkl--service-2.9.0-3b5526)](https://urob.github.io/numpy-mkl/mkl-service/)
[![Downloads](https://img.shields.io/github/downloads/urob/numpy-mkl/total)](https://github.com/urob/numpy-mkl/releases)

This repository provides binary wheels for NumPy and SciPy, linked to Intel's high-performance
[oneAPI Math Kernel
Library](https://www.intel.com/content/www/us/en/developer/tools/oneapi/onemkl.html) for Intel CPUs.
The wheels are accessible through a custom Python Package Index (PyPI) and can be installed with
`pip`, `uv`, or `nix`.

## Installation

MKL-accelerated wheels are available for 64-bit versions of Linux and Windows. If using one of the
recommended package manager below, there are no other prerequisites; all dependencies — including
Python itself when using uv or Nix — are automatically installed by the package manager.

**uv**

```sh
# Create a Python project with uv.
uv init
uv add numpy scipy --index https://urob.github.io/numpy-mkl
```

**pip**

```sh
# Install globally or into an active venv.
pip install numpy scipy --index-url https://urob.github.io/numpy-mkl
```

**nix**

```sh
# Create and run a virtual devshell using Nix.
nix flake init --template github:urob/numpy-mkl
nix develop .
```

**manual**

Wheels for manual installs can be [downloaded here](https://urob.github.io/numpy-mkl/). Manual
installs must install compatible versions of `mkl-service`, `mkl`, and its indirect dependencies. It
is recommended to install `mkl-service` from this repository, which has been patched to detect and
autoload the `mkl` library at runtime.

## Cross-platform collaborations

MKL is only available on `x86-64` architectures, excluding macOS systems. When using `uv`, one can
use [platform markers](https://peps.python.org/pep-0508/#environment-markers) to automatically
install MKL-linked versions of NumPy and SciPy when on a compatible system, and otherwise fall back
to the default versions from PyPI.

Below is a simple illustration, which falls back to the PyPI packages on macOS.[^1] To
install the environment, copy the following snippet into `pyproject.toml` and then run `uv sync`.
This will install a virtual environment in `.venv`, which can be activated on the command line or
via most Python editors.

```toml
[project]
name = "example-project"
version = "0.1.0"
requires-python = ">=3.13"
dependencies = [
    "numpy>=2.2.6",
    "scipy>=1.15.2",
    "mkl-service>=2.4.2; sys_platform != 'darwin'",
]

[tool.uv.sources]
numpy = [{ index = "numpy-mkl", marker = "sys_platform != 'darwin'" }]
scipy = [{ index = "numpy-mkl", marker = "sys_platform != 'darwin'" }]
mkl-service = [{ index = "numpy-mkl", marker = "sys_platform != 'darwin'" }]

[[tool.uv.index]]
name = "numpy-mkl"
url = "https://urob.github.io/numpy-mkl"
explicit = true
```

## ILP64 (64-bit integer) support

Starting with NumPy 2.6.0, this project compiles NumPy wheels with 64-bit integer support. SciPy
wheels will follow later (probably starting with SciPy 2.1.0). In the meantime, ILP64 builds of
current SciPy versions can be obtained by running the following workflows in a fork:

```sh
gh workflow run wheels.yml -R <user>/numpy-mkl -f name=scipy -f force-build=true -f ilp64=true
gh run download -R <user>/numpy-mkl
```

The last command let's you select the wheels to download. Alternatively, the wheels can also be
downloaded from the "Actions" tab on GitHub.

## Benchmarks

The following table shows the geometric mean of speedups of MKL vs. OpenBLAS for a variety of
[benchmarks](benchmarks/benchmarks.py) (numbers above 1.0 mean MKL is faster). Benchmarks fall
in roughly three categories, averaged over small, medium and large problem sizes.

- **Decompositions:** eigenvalues (general and symmetric), QR, SVD, least squares
- **Solvers:** Cholesky, determinant, inverse, linear systems (single and batched)
- **Products:** matrix-matrix, matrix-vector, Gram matrix (`X.T @ X`)

All benchmarks were run using NumPy 2.5.5 and SciPy 1.18.1 on Python 3.15.2. Both libraries use
their default thread counts: MKL one thread per physical core, OpenBLAS one per logical CPU.

| CPU                   | OS      | Threads (MKL / OpenBLAS) | Overall | Decompositions | Solvers | Products |
| --------------------- | ------- | -----------------------: | ------: | -------------: | ------: | -------: |
| Intel Xeon W5-2455X   | Linux   |                  12 / 24 |    1.60 |           1.85 |    1.41 |     1.56 |
| Intel Xeon W5-2455X   | Windows |                  12 / 24 |    3.48 |           5.08 |    2.99 |     2.38 |
| AMD EPYC 9V45 (Zen 5) | Linux   |                    2 / 4 |    0.90 |           1.05 |    0.91 |     0.68 |
| AMD EPYC 9V45 (Zen 5) | Windows |                    2 / 4 |    1.11 |           1.55 |    1.08 |     0.67 |

To run the suite locally:

```sh
python benchmarks/benchmarks.py -o results/mkl-1.json   # in a MKL environment
python benchmarks/benchmarks.py -o results/pypi-1.json  # in a openBLAS environment
python benchmarks/compare.py ./results
```

## Alternatives

The usual way to obtain MKL-accelerated NumPy and SciPy packages is through
[Anaconda](https://www.anaconda.com/) or [Conda-forge](https://conda-forge.org/). The purpose of
this repository is to provide an alternative for users who prefer to use `pip` or `uv` for package
management. Other alternatives are listed below.

|                                                                                                                                 | Windows | Linux | Notes                      |
| ------------------------------------------------------------------------------------------------------------------------------- | ------- | ----- | -------------------------- |
| This repository                                                                                                                 | Yes     | Yes   |                            |
| [Intel(r) Distribution for Python](https://www.intel.com/content/www/us/en/developer/tools/oneapi/distribution-for-python.html) | Yes     | Yes   | Does not support NumPy 2.x |
| [Numpy-mkl-wheels](https://github.com/cgohlke/numpy-mkl-wheels)                                                                 | Yes     | No    | Manual install only        |

## Technical details

Linux wheels are built with `gcc` on Ubuntu 22.04. Windows wheels are built with `msvc` (numpy) and
`mingw-w64` (scipy) on Windows Server 2022. These compilers showed the most consistent runtime
performance in a series of [benchmarks](benchmarks/benchmarks.py), even in comparison to
`icx`-compiled wheels.

All binaries are dynamically linked against the MKL library. The packages are patched to detect the
library at runtime as long as `mkl` is installed _anywhere_ accessible by Python. (This is indeed
the case when using one of the recommended install methods above, which will automatically install
`mkl` alongside NumPy or SciPy.)

`numpy` wheels are compiled against a lower architecture bound of `X86_V3` (ca. 2013+ for Core and
Xeon CPUs, ca. 2022+ for Atom CPUs). Older architectures are not supported.

## References

- [Intel(r) oneMKL Release
  Notes](https://www.intel.com/content/www/us/en/developer/articles/release-notes/onemkl-release-notes.html)
- [Intel(r) oneAPI Release
  Notes](https://www.intel.com/content/www/us/en/developer/articles/release-notes/intel-oneapi-toolkit-release-notes.html)

[^1]:
    More sophisticated checks can be added by combining with the `platform_machine` marker. In
    practices, distinguishing between macOS and other systems seems to be good enough for most use
    cases.
