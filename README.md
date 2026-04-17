# Praxis

A self-organizing team of AI agents that collaborates to build software.

## Why "Praxis"?

*Praxis* (Greek: *praxis*, "practice, action, doing") means theory put into action.
It captures the core philosophy: AI agents practicing XP, doing Kaizen,
learning through continuous collaboration. Not just talking about building
software -- actually building it, together.

## Goals

- Orchestrate multiple AI agents collaborating in real time on a shared codebase
- Use bash as the sole tool interface -- agents interact with the world
  through shell commands, just like developers do
- Model real pair/mob programming: Driver/Navigator roles, turn-taking,
  shared context, role rotation
- Stay model-agnostic: support Claude, GPT, Gemini, and local models
  (Gemma, Qwen, etc.) through a provider-agnostic LLM client
- Apply Agile principles (XP, Kaizen, Kanban) to agent workflow orchestration

## Non-Goals

- Not a general-purpose AI framework -- focused specifically on collaborative
  software development
- Not a chatbot or conversational UI -- agents communicate to build, not to chat
- Not trying to replace human developers -- humans participate as peers in
  the mob

## Getting Started

### Prerequisites

- Erlang/OTP 28.4.2+
- Elixir 1.19.5+
- [mise](https://mise.jdx.dev/) (recommended for version management)

### Setup

```sh
git clone https://github.com/boochtek/praxis.git
cd praxis
make setup
```

### Usage

```sh
# Coming soon
mix praxis.session --agents 2 --task "implement user authentication"
```

## Development

```sh
make setup    # Install dependencies
make test     # Run tests
make lint     # Run linters (Credo + format check)
make ci       # Run lint + test
```

## Architecture

Praxis leverages Elixir/OTP's actor model -- the same concurrency primitives
that AI agent frameworks are reinventing already exist in the BEAM VM.

- **Session** (GenServer) -- shared context, turn management, conversation history
- **Agent** (GenServer) -- one process per AI agent, with Driver/Navigator roles
- **LLM Client** -- provider-agnostic behavior with adapters (Anthropic, OpenAI, Ollama)
- **Bash Tool** -- the single tool: execute shell commands and capture output

See [docs/architecture.md](docs/architecture.md) for details.

## License

[MIT](LICENSE.md)
