# Praxis

A self-organizing team of AI agents that collaborates to build software,
using Elixir/OTP's actor model for orchestration. Bash is the sole tool
interface -- agents interact with the world through shell commands.

## Architecture

Flat OTP application (`mix new --sup`). Key modules:

- `Praxis.Session` — GenServer managing shared context and turn-taking
- `Praxis.Agent` — GenServer per AI agent (Driver/Navigator roles)
- `Praxis.LLM.Client` — provider-agnostic behavior with adapters
- `Praxis.Tool.Bash` — the single tool: execute and capture shell output
- `Praxis.Conversation` — message history and shared context

## Development Workflow

- Follow TDD: write tests first, then implement
- Follow the `documentation` skill: update docs with code changes, use ADRs for decisions
- Run `make ci` before committing

## Conventions

- Standard Elixir formatting (`mix format`)
- Strict Credo linting (`mix credo --strict`)
- Immutability: initialize all GenServer state in `init/1`, no post-init mutations
- Provider-agnostic: never hard-code LLM provider assumptions
- All external interaction goes through `Praxis.Tool.Bash`

## Key Decisions

See `docs/adr/` for architecture decision records.

- ADR-001: Project creation — Elixir, flat OTP app, MIT license
- ADR-002: Bash as sole tool interface
- ADR-003: Peer conversation model (Driver/Navigator, not subagent hierarchy)

## Documentation

Documentation lives in `docs/` and serves as the project's knowledge base.

- Update docs alongside code changes -- never as separate commits
- Add ADRs for any significant technical decision
- Keep `docs/sources/` for immutable reference material
- Follow the `documentation` skill for full guidance
