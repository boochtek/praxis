# Configuration

Praxis follows the [XDG Base Directory Specification][xdg] for file placement,
with an `ai` namespace shared across AI tools.

## Directory Layout

| Purpose | Path | XDG Variable |
|---------|------|--------------|
| User config | `~/.config/ai/` | `XDG_CONFIG_HOME` |
| Project config | `./.ai/` | — |
| Persistent data | `~/.local/share/praxis/` | `XDG_DATA_HOME` |
| Cache | `~/.cache/praxis/` | `XDG_CACHE_HOME` |
| Runtime (sockets, PIDs) | `$XDG_RUNTIME_DIR/praxis/` | `XDG_RUNTIME_DIR` |

## Config Lookup Order

Project-level config (`./.ai/`) overrides user-level config (`~/.config/ai/`).
This follows the same pattern as `.gitconfig` vs. per-repo `.git/config`.

## Environment Variables

Secrets (API keys) are stored in `.env` at the project root, loaded
automatically by [mise][mise]. This file is gitignored.

Required variables are documented in `.env.example`.

### Current Variables

| Variable | Provider | Required |
|----------|----------|----------|
| `ANTHROPIC_API_KEY` | Anthropic (Claude) | For Anthropic tests |
| `OPENAI_API_KEY` | OpenAI | For OpenAI tests |
| `OLLAMA_BASE_URL` | Ollama (local) | No (defaults to `http://localhost:11434`) |

## Data Files

- **Conversation history** — `~/.local/share/praxis/history/`
- **Session state** — `~/.local/share/praxis/sessions/`

## Cache Files

- **Model metadata** — `~/.cache/praxis/models/`

Caches are safe to delete at any time.

[xdg]: https://specifications.freedesktop.org/basedir-spec/latest/
[mise]: https://mise.jdx.dev/
