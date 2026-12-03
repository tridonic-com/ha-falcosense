# CLAUDE.md

Guidance for Claude Code when working in this repository.

## What this repo is

The standalone **falcoSENSE** custom integration (Tridonic falcoSENSE presence
sensors), distributed through HACS / the Home Assistant marketplace. The
integration code lives in `custom_components/falcosense/` and imports the
upstream `falcosense` library.

## Git workflow

- Work on a feature branch created from `main`; never commit directly to `main`.
- Pull the latest `main` from the `github` remote before creating the branch.
- Name the branch after the change it makes (short, descriptive, feature-matching).

## Development commands

- Set up a virtualenv and install dev dependencies: `pip install -r requirements-dev.txt`.
- Install the git hooks: `pre-commit install --install-hooks && pre-commit install --hook-type pre-push`.
- Run the full quality gate manually: `pre-commit run --all-files`.
- Checks: `ruff check custom_components`, `ruff format custom_components`,
  `mypy custom_components`, `pytest`.

The ruff ruleset and mypy strict settings in `pyproject.toml` mirror Home
Assistant Core. ruff + mypy run on commit; pytest runs on push.

## Running a live instance

Develop against an **unmodified** Home Assistant Core checkout — core is only a
runtime, the integration never lives under `homeassistant/components/`. Load it
the way a HACS user does, from `<config>/custom_components/`:

- `scripts/link-into-core.sh [CORE_CHECKOUT]` symlinks
  `custom_components/falcosense` into the core checkout's
  `config/custom_components/` (defaults to `../core` or `$HA_CORE`). Edits here
  are picked up on the next core restart; you always edit and commit in this repo.
- Install the manifest `requirements` once into the core venv
  (`pip install falcosense==…`), then run `hass -c config --debug` from the core
  checkout.
- The "custom integration" warning HA logs for `falcosense` is expected — it
  confirms you are exercising the HACS path, not a core-embedded copy.

## Testing

- Tests live in `tests/` and use `pytest-homeassistant-custom-component` for the
  Home Assistant test harness.
- Follow Home Assistant Core's test conventions: type-annotate every test
  parameter, prefer concrete types over `Any`, prefer `pytest.mark.parametrize`
  over duplicated bodies, use Syrupy `.ambr` snapshots, avoid branching in tests.

## Good practices (mirrors Home Assistant Core)

- Keep comments concise and explain *why*, never *what*; no section/divider
  comments.
- Constants used by more than one module go in `const.py`; never import a
  constant from one platform module into another.
- Keep try-clauses as small as possible; prefer direct key access when a key is
  guaranteed to exist.
- This project follows the Open Home Foundation AI Policy: a human must review
  and understand every change. Do not open or comment on issues/PRs
  autonomously.
