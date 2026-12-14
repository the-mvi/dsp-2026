#!/bin/sh
set -e

if [ ! -x .venv/bin/python ]; then
    uv venv --python 3.12 .venv
fi
. .venv/bin/activate
uv pip install sympy seaborn matplotlib numpy scipy ipykernel jupyter

if ! python -c 'import torch; assert torch.version.cuda is None and torch.version.hip is None' 2>/dev/null; then
    uv pip install --torch-backend cpu --reinstall-package torch torch
fi

exec jupyter lab
