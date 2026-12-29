# Do not edit, generated automatically by <tools/update-nix-wheels>.
#
# One internally consistent resolution per python version, produced by
# `uv pip compile --index-url https://urob.github.io/numpy-mkl --python <interpreter>
#  --python-version <version> --python-platform x86_64-manylinux_2_28`, where keys like
# "3.15" resolve with the default build (3.15+gil) and keys like "3.15t" with
# the free-threaded one, which nix/lib.nix selects for pythonXYZFreeThreading.
{
  "3.12" = {
    intel-cmplr-lib-ur = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/10/19/ff68ffe779e5f9d0431e20cf016c15e2bed0b67c9adc3d76329a75d4656e/intel_cmplr_lib_ur-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-cfJI5uFjb13hQOWiyj/7idVUJpo5afL4si1oGax9LPY=";
    };
    intel-openmp = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/ef/bd/d1e8fad6999a1f281f6034565d43a8d5e1472635ce35e53e300fc4cac86b/intel_openmp-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-1lkt7pIZCboTuuSgoL/Ya81M+W11ZwqUqS5ZhABIfkU=";
    };
    mkl = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/9b/bf/383e5de35435bf44813fe71b9b094f344752c99af456b5a65712e0f4f5f7/mkl-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-is58D+FoHW7dXojK7JfOpSzFc6gu2/7+tu8mO7TogDQ=";
    };
    mkl-service = {
      version = "2.9.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.15/mkl_service-2.9.0-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-VdRek72Tm8d3IXORQfbNXQn6DsiKgWZXHeCiwmd5Mto=";
    };
    numpy = {
      version = "2.6.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.27/numpy-2.6.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-qnZFrVnUyP0xEF7lSFkVDPD3JjlBltbDlwSDaYnuxa8=";
    };
    scipy = {
      version = "1.18.1";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.12/scipy-1.18.1-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-F4kTg3Wnf2zL3utZwCEMMMDGwJALr0LtIPUUhT9uFv0=";
    };
    tbb = {
      version = "2023.3.0";
      url = "https://files.pythonhosted.org/packages/c6/b8/e0bdb87b49975cb183c74a81b3967df3c88a49a2669541c06d6e4b0973d7/tbb-2023.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-rYhKi3svfcyA+/yZW41Ud4pzsaLL59z56GciTM/qJe0=";
    };
    tcmlib = {
      version = "1.7.0";
      url = "https://files.pythonhosted.org/packages/84/5e/c04170b254b1a963c39aa8b084c28fac2d6975fc6dd7a4e3253f2aa3d0d6/tcmlib-1.7.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-5pfbg+auqJhU3bEo+Tg07OsDQVNYw/9/3nxHktrcJdU=";
    };
    umf = {
      version = "1.3.0";
      url = "https://files.pythonhosted.org/packages/af/ea/83fe94beb0fa9f1f53ee279a4584408f9fb3569568de72579817106ab171/umf-1.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-JUKJWfT+kinRlR4kgfRng0sOydfWrKWev4uY9LCt+D8=";
    };
  };
  "3.13" = {
    intel-cmplr-lib-ur = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/10/19/ff68ffe779e5f9d0431e20cf016c15e2bed0b67c9adc3d76329a75d4656e/intel_cmplr_lib_ur-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-cfJI5uFjb13hQOWiyj/7idVUJpo5afL4si1oGax9LPY=";
    };
    intel-openmp = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/ef/bd/d1e8fad6999a1f281f6034565d43a8d5e1472635ce35e53e300fc4cac86b/intel_openmp-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-1lkt7pIZCboTuuSgoL/Ya81M+W11ZwqUqS5ZhABIfkU=";
    };
    mkl = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/9b/bf/383e5de35435bf44813fe71b9b094f344752c99af456b5a65712e0f4f5f7/mkl-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-is58D+FoHW7dXojK7JfOpSzFc6gu2/7+tu8mO7TogDQ=";
    };
    mkl-service = {
      version = "2.9.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.15/mkl_service-2.9.0-cp313-cp313-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-LKOGIgtv9BTJvnddw5sK2Uhiz2MK0R9HOvhSRhb+cNk=";
    };
    numpy = {
      version = "2.6.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.27/numpy-2.6.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-aXZxhM5cv1nGjijW28ztpg1cNMr2xplhascyp0UVZGg=";
    };
    scipy = {
      version = "1.18.1";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.12/scipy-1.18.1-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-G5hunGz36NpHdSKXA/aPNFxquOaQhajkx7jZiK4SN+0=";
    };
    tbb = {
      version = "2023.3.0";
      url = "https://files.pythonhosted.org/packages/c6/b8/e0bdb87b49975cb183c74a81b3967df3c88a49a2669541c06d6e4b0973d7/tbb-2023.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-rYhKi3svfcyA+/yZW41Ud4pzsaLL59z56GciTM/qJe0=";
    };
    tcmlib = {
      version = "1.7.0";
      url = "https://files.pythonhosted.org/packages/84/5e/c04170b254b1a963c39aa8b084c28fac2d6975fc6dd7a4e3253f2aa3d0d6/tcmlib-1.7.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-5pfbg+auqJhU3bEo+Tg07OsDQVNYw/9/3nxHktrcJdU=";
    };
    umf = {
      version = "1.3.0";
      url = "https://files.pythonhosted.org/packages/af/ea/83fe94beb0fa9f1f53ee279a4584408f9fb3569568de72579817106ab171/umf-1.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-JUKJWfT+kinRlR4kgfRng0sOydfWrKWev4uY9LCt+D8=";
    };
  };
  "3.14" = {
    intel-cmplr-lib-ur = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/10/19/ff68ffe779e5f9d0431e20cf016c15e2bed0b67c9adc3d76329a75d4656e/intel_cmplr_lib_ur-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-cfJI5uFjb13hQOWiyj/7idVUJpo5afL4si1oGax9LPY=";
    };
    intel-openmp = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/ef/bd/d1e8fad6999a1f281f6034565d43a8d5e1472635ce35e53e300fc4cac86b/intel_openmp-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-1lkt7pIZCboTuuSgoL/Ya81M+W11ZwqUqS5ZhABIfkU=";
    };
    mkl = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/9b/bf/383e5de35435bf44813fe71b9b094f344752c99af456b5a65712e0f4f5f7/mkl-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-is58D+FoHW7dXojK7JfOpSzFc6gu2/7+tu8mO7TogDQ=";
    };
    mkl-service = {
      version = "2.9.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.15/mkl_service-2.9.0-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-h+z2QjoeDmeezWChbSVIk23oHAqJTIXqrqt3QhjtbKM=";
    };
    numpy = {
      version = "2.6.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.27/numpy-2.6.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-f28Vup350igYftboCMQcFSDZGffakJkAvkNNuhJTfXw=";
    };
    scipy = {
      version = "1.18.1";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.12/scipy-1.18.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-sZyEHDLGDx0kW3C1+zkn3FWtMSt0vTBIj3C9qr+4c0c=";
    };
    tbb = {
      version = "2023.3.0";
      url = "https://files.pythonhosted.org/packages/c6/b8/e0bdb87b49975cb183c74a81b3967df3c88a49a2669541c06d6e4b0973d7/tbb-2023.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-rYhKi3svfcyA+/yZW41Ud4pzsaLL59z56GciTM/qJe0=";
    };
    tcmlib = {
      version = "1.7.0";
      url = "https://files.pythonhosted.org/packages/84/5e/c04170b254b1a963c39aa8b084c28fac2d6975fc6dd7a4e3253f2aa3d0d6/tcmlib-1.7.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-5pfbg+auqJhU3bEo+Tg07OsDQVNYw/9/3nxHktrcJdU=";
    };
    umf = {
      version = "1.3.0";
      url = "https://files.pythonhosted.org/packages/af/ea/83fe94beb0fa9f1f53ee279a4584408f9fb3569568de72579817106ab171/umf-1.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-JUKJWfT+kinRlR4kgfRng0sOydfWrKWev4uY9LCt+D8=";
    };
  };
  "3.15" = {
    intel-cmplr-lib-ur = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/10/19/ff68ffe779e5f9d0431e20cf016c15e2bed0b67c9adc3d76329a75d4656e/intel_cmplr_lib_ur-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-cfJI5uFjb13hQOWiyj/7idVUJpo5afL4si1oGax9LPY=";
    };
    intel-openmp = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/ef/bd/d1e8fad6999a1f281f6034565d43a8d5e1472635ce35e53e300fc4cac86b/intel_openmp-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-1lkt7pIZCboTuuSgoL/Ya81M+W11ZwqUqS5ZhABIfkU=";
    };
    mkl = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/9b/bf/383e5de35435bf44813fe71b9b094f344752c99af456b5a65712e0f4f5f7/mkl-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-is58D+FoHW7dXojK7JfOpSzFc6gu2/7+tu8mO7TogDQ=";
    };
    mkl-service = {
      version = "2.9.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.20/mkl_service-2.9.0-cp315-cp315-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-b7mtqy0r9bFQQhao1lXtCosPr8t+FhjtFv1XPCCSgzk=";
    };
    numpy = {
      version = "2.6.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.27/numpy-2.6.0-cp315-cp315-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-Fu1LYoWq7k84x71udANcF8PkftWWOFtAmfVLNwD3LNU=";
    };
    scipy = {
      version = "1.18.1";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.22/scipy-1.18.1-cp315-cp315-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-h+K7MCdgp1xml9GjmOWsl40LekPDe1m/bqbaeX1NXEU=";
    };
    tbb = {
      version = "2023.3.0";
      url = "https://files.pythonhosted.org/packages/c6/b8/e0bdb87b49975cb183c74a81b3967df3c88a49a2669541c06d6e4b0973d7/tbb-2023.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-rYhKi3svfcyA+/yZW41Ud4pzsaLL59z56GciTM/qJe0=";
    };
    tcmlib = {
      version = "1.7.0";
      url = "https://files.pythonhosted.org/packages/84/5e/c04170b254b1a963c39aa8b084c28fac2d6975fc6dd7a4e3253f2aa3d0d6/tcmlib-1.7.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-5pfbg+auqJhU3bEo+Tg07OsDQVNYw/9/3nxHktrcJdU=";
    };
    umf = {
      version = "1.3.0";
      url = "https://files.pythonhosted.org/packages/af/ea/83fe94beb0fa9f1f53ee279a4584408f9fb3569568de72579817106ab171/umf-1.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-JUKJWfT+kinRlR4kgfRng0sOydfWrKWev4uY9LCt+D8=";
    };
  };
  "3.15t" = {
    intel-cmplr-lib-ur = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/10/19/ff68ffe779e5f9d0431e20cf016c15e2bed0b67c9adc3d76329a75d4656e/intel_cmplr_lib_ur-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-cfJI5uFjb13hQOWiyj/7idVUJpo5afL4si1oGax9LPY=";
    };
    intel-openmp = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/ef/bd/d1e8fad6999a1f281f6034565d43a8d5e1472635ce35e53e300fc4cac86b/intel_openmp-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-1lkt7pIZCboTuuSgoL/Ya81M+W11ZwqUqS5ZhABIfkU=";
    };
    mkl = {
      version = "2026.3.0";
      url = "https://files.pythonhosted.org/packages/9b/bf/383e5de35435bf44813fe71b9b094f344752c99af456b5a65712e0f4f5f7/mkl-2026.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-is58D+FoHW7dXojK7JfOpSzFc6gu2/7+tu8mO7TogDQ=";
    };
    mkl-service = {
      version = "2.9.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.20/mkl_service-2.9.0-cp315-cp315t-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-rYngkguVfKakPPPh8DTS36U3uLtQDyABMYgVr1NrQlo=";
    };
    numpy = {
      version = "2.6.0";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.27/numpy-2.6.0-cp315-cp315t-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-1bGAy8aZlS9FuIeIXWg1OBw0P8comRbaSOh6DwputYg=";
    };
    scipy = {
      version = "1.18.1";
      url = "https://github.com/urob/numpy-mkl/releases/download/0.3.24/scipy-1.18.1-cp315-cp315t-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl";
      hash = "sha256-c09dL1IgVQsfz6iUWCyI7GJk1NVIYS8lZmCGz7ql0/o=";
    };
    tbb = {
      version = "2023.3.0";
      url = "https://files.pythonhosted.org/packages/c6/b8/e0bdb87b49975cb183c74a81b3967df3c88a49a2669541c06d6e4b0973d7/tbb-2023.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-rYhKi3svfcyA+/yZW41Ud4pzsaLL59z56GciTM/qJe0=";
    };
    tcmlib = {
      version = "1.7.0";
      url = "https://files.pythonhosted.org/packages/84/5e/c04170b254b1a963c39aa8b084c28fac2d6975fc6dd7a4e3253f2aa3d0d6/tcmlib-1.7.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-5pfbg+auqJhU3bEo+Tg07OsDQVNYw/9/3nxHktrcJdU=";
    };
    umf = {
      version = "1.3.0";
      url = "https://files.pythonhosted.org/packages/af/ea/83fe94beb0fa9f1f53ee279a4584408f9fb3569568de72579817106ab171/umf-1.3.0-py2.py3-none-manylinux_2_28_x86_64.whl";
      hash = "sha256-JUKJWfT+kinRlR4kgfRng0sOydfWrKWev4uY9LCt+D8=";
    };
  };
}
