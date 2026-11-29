default:
    @just --list

# Remove build output. Rebuilt by the next build or dev run.
clean:
    rm -rf _site .ruff_cache

# Also remove installed dependencies (frees the most space). Reinstall: bun install; Python .venv has no documented install steps in README, recreate manually
clean-all: clean
    rm -rf node_modules .venv
