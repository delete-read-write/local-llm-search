ruff := "uv run --locked ruff"

_default:
    @just --list --unsorted

# Install the locked environment
[group('Environment')]
setup:
    uv sync --locked

# Run all checks without changing files
[group('Code Checks')]
check: lint format-check typecheck

# Check for lint errors
[group('Code Checks')]
lint:
    {{ruff}} check .

# Check formatting
[group('Code Checks')]
format-check:
    {{ruff}} format --check .

# Check types
[group('Code Checks')]
typecheck:
    uv run --locked mypy

# Fix lint errors, format, then run all checks
[group('Code Fixes')]
fix: lint-fix format check

# Apply safe lint fixes; `lint` reports what is left
[group('Code Fixes')]
lint-fix:
    {{ruff}} check --fix --exit-zero .

# Format the code
[group('Code Fixes')]
format:
    {{ruff}} format .
