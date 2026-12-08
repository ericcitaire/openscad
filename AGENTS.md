# AGENTS.md

## Project

OpenSCAD fork. Sources are C++/CMake; generated files live in `build/`.

## Commands

The [`justfile`](justfile) is the source of truth (`just --list`):

- `just build` — configure and compile into `build/`.
- `just run` — run `build/openscad`.
- `just test` — run `ctest` against the existing build.
- `just clean` — remove `build/`.

AppImage packaging is out of scope for this task runner: the toolchain lives in
`scripts/docker/appimage-base/` and has no single documented command.

## T3 scripts

[`t3.scripts.json`](t3.scripts.json) maps the zero-argument recipes to T3
project scripts. On a new environment, find the project with
`t3_project_list`, then apply its `scripts` array with `t3_project_update`
(it replaces the whole list). T3 scripts are not
versioned; this file is. `just` must be installed (`cargo install just`).
