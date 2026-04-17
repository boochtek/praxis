# Contributing to Praxis

Thank you for your interest in contributing to Praxis!

## Development Setup

```sh
git clone https://github.com/boochtek/praxis.git
cd praxis
make setup
```

## Workflow

1. Fork the repo and create a feature branch
2. Write tests first (TDD)
3. Implement until tests pass
4. Run `make ci` to ensure lint + tests pass
5. Open a pull request

## Code Style

- Follow standard Elixir conventions
- Run `mix format` before committing
- Run `mix credo --strict` and fix warnings
- Prefer immutable data and functional patterns
- Initialize all state in constructors (GenServer `init/1`)

## Commit Messages

- Use imperative mood ("Add feature" not "Added feature")
- Keep the first line under 72 characters
- Reference issues when applicable

## Architecture Decision Records

For significant design decisions, add an ADR in `docs/adr/`.
See existing ADRs for the format.
