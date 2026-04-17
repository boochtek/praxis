# 2. Bash as Sole Tool Interface

Date: 2026-04-17

## Status

Accepted

## Context

AI agent frameworks typically provide many tools: file read/write, web search,
code execution, database queries, etc. Each tool adds complexity, security
surface area, and implementation burden.

Developers interact with their systems primarily through the terminal. Tools
like Claude Code and Codex already demonstrate that bash is sufficient for
software development tasks.

## Decision

Bash is the only tool available to agents. All interaction with the filesystem,
build tools, test runners, version control, and external services goes through
shell commands.

## Consequences

- **Simpler implementation:** one tool to build, secure, and maintain.
- **Mirrors real development:** agents work the same way developers do.
- **Auditable:** every agent action is a shell command that can be logged
  and replayed.
- **Sandboxable:** standard OS mechanisms (containers, chroot, namespaces)
  can restrict what agents can do.
- **Slower for some operations:** reading a file via `cat` is slower than
  a native file read, but the simplicity trade-off is worth it at this stage.
- **Security risk:** arbitrary shell execution is powerful. Must run in
  sandboxed environments and review agent actions.
