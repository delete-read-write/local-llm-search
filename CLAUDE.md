# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project status

`local-llm-search` is an early-stage Python package. Only the tooling is in place: `src/local_llm_search/__init__.py` is empty, there are no runtime dependencies and no tests. No architecture has been chosen yet, so ask before picking an LLM backend, search method or storage.

## Commands

The project uses [uv](https://docs.astral.sh/uv/) for the environment and [just](https://just.systems/) as the command runner.

```sh
just setup      # install the locked environment (uv sync --locked)
just check      # lint, format check and mypy; run before finishing a change
just fix        # apply safe lint fixes, format, then run `just check`
just typecheck  # mypy only
```

Check a single file: `uv run --locked ruff check <path>` or `uv run --locked mypy <path>`.

## Pre-commit hooks

Hooks run on `git commit` and only check files, they never change them: Ruff, mypy, basic file checks (TOML and YAML syntax, large files, merge conflicts, private keys), `pyproject.toml` validation and typos.

```sh
uv run --locked pre-commit install          # enable the hooks, once per clone
uv run --locked pre-commit run --all-files  # run all hooks manually
```

- If a hook fails, fix the cause (`just fix` helps with Ruff errors) and commit again. Do not skip hooks with `--no-verify`.
- Keep new hooks check-only unless the user asks otherwise.

## Dependencies

Add packages with `uv add <package>` (`uv add --dev <package>` for tooling). The recipes run with `--locked`, so they fail if `pyproject.toml` is edited by hand without updating `uv.lock`. Commit both files together.

## Conventions

- Python 3.15 or newer; there is no need to support older versions.
- Ruff uses its default rules plus the groups in `extend-select`. Do not switch to `select`: it replaces the defaults and disables most of them.
- mypy runs in `strict` mode with extra error codes, so everything under `src` needs full type annotations, and `# type: ignore` must name an error code.
- Every package directory needs an `__init__.py` (ruff `INP001`).
- Commit messages follow Conventional Commits in English, e.g. `chore: configure Ruff and mypy`.
- Do not put a link to the Claude session or the model name in commit messages. Credit Claude only as `Co-authored-by: Claude <noreply@anthropic.com>`.
- Default branch is `master`; work happens on prefixed branches such as `chore/bootstrap`.

## Comments

- Do not write comments by default, in code or in config files (YAML, TOML, justfile). Add one only where something is genuinely hard to follow.
- If you are not sure a comment is needed, ask the user.

## Commits

- One commit covers one area of responsibility. For example, Ruff and mypy settings and just recipes are separate commits.
- If it is not clear whether changes belong to the same area, or how to split them into commits, ask the user instead of deciding yourself.
- Before making a new commit, ask the user whether to merge the changes into an existing commit or create a separate one.

## Commit order

"Above" means newer, as in `git log`.

- If the user's commits should be above yours, keep them there. Do not place your commit above them, including when amending or rebasing.
- If the intended order is not clear, ask the user before committing or rewriting history.
