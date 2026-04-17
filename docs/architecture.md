# Architecture

Praxis is a flat OTP application that orchestrates AI agents for collaborative
software development. It leverages Elixir's actor model -- each agent runs
as an isolated process, communicating through message passing.

## Process Architecture

```
Praxis.Application (Supervisor)
  |
  +-- Praxis.Session (GenServer)
  |     Manages shared conversation context, turn-taking,
  |     and role assignments (Driver/Navigator).
  |
  +-- Praxis.Agent (GenServer, one per agent)
  |     Wraps an LLM client. Receives context, produces
  |     actions (bash commands or messages to other agents).
  |
  +-- Praxis.Tool.Bash (executes shell commands)
        Captures stdout/stderr, enforces timeouts,
        returns results to the requesting agent.
```

## Collaboration Model

Agents collaborate using the **Driver/Navigator** pattern from Extreme
Programming:

1. **Navigator** states intent ("Let's write the test for X")
2. **Driver** executes bash commands to implement
3. Both agents see all bash output (shared context)
4. **Navigator** reviews results, suggests next step
5. Roles rotate at natural breakpoints

The Session GenServer coordinates turn-taking and ensures both agents
maintain a consistent view of the conversation and workspace state.

## LLM Client

The `Praxis.LLM.Client` behaviour defines a provider-agnostic interface.
Adapters implement it for specific providers:

- `Praxis.LLM.Adapters.Anthropic` -- Claude API
- `Praxis.LLM.Adapters.OpenAI` -- GPT API
- `Praxis.LLM.Adapters.Ollama` -- local models (Gemma, Qwen, etc.)

## Tool Interface

Bash is the sole tool. Agents can only interact with the outside world
by executing shell commands. This constraint:

- Mirrors how developers actually work
- Keeps the tool surface minimal and auditable
- Makes agent actions reproducible
- Enables sandboxing through standard OS mechanisms
