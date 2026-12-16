"""Run an edtrace lecture module.

    uv run python execute.py -m lecture_01

The lecture files are edtrace programs. This launcher forwards to
``python -m edtrace.execute`` and writes ``var/traces/<module>.json``.
"""

import runpy
import sys

if __name__ == "__main__":
    sys.argv[0] = "edtrace.execute"
    runpy.run_module("edtrace.execute", run_name="__main__")
