# CS336: Language Modeling from Scratch

Executable lecture notes for Stanford's [CS336](https://cs336.stanford.edu/) (Spring 2026).

These programs are the official lecture traces from [stanford-cs336/lectures](https://github.com/stanford-cs336/lectures). They are [edtrace](https://github.com/percyliang/edtrace) programs, not marimo notebooks. The lecture text is unchanged. Slide PDFs and large datasets are not included. Figures the lectures display are in `images/`.

## Install

```sh
uv sync
```

## Run a lecture

```sh
uv run python execute.py -m lecture_01
```

That writes `var/traces/lecture_01.json`. Other traces in this repo: `lecture_02`, `lecture_06`, `lecture_07`, `lecture_10`, `lecture_12`, `lecture_13`, `lecture_14`, `lecture_17`.

## View the trace

From a fresh clone (Node.js and npm are required for the viewer):

```sh
uv sync
uv run python execute.py -m lecture_01
./scripts/view.sh
```

`scripts/view.sh` clones [edtrace](https://github.com/percyliang/edtrace) into `edtrace/` when that checkout is missing, installs the frontend dependencies, and runs `npm run --prefix=edtrace/frontend dev`. The `edtrace/` directory is gitignored.

Open http://localhost:5173?trace=var/traces/lecture_01.json

The same lecture is on the course page: https://cs336.stanford.edu/lectures/?trace=lecture_01

## Attribution

Lecture programs, figures, and references are Stanford CS336 course materials from [stanford-cs336/lectures](https://github.com/stanford-cs336/lectures). Course site: https://cs336.stanford.edu/
