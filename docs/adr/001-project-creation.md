# 1. Project Creation

Date: 2026-04-17

## Status

Accepted

## Context

We want to build a system where multiple AI agents collaborate to build
software, modeled on real pair/mob programming practices. We need to choose
a language, framework, and project structure.

Key requirements:

- Lightweight concurrent processes for agent isolation
- Message passing between agents
- Fault tolerance (agents can fail without crashing the system)
- Provider-agnostic LLM integration
- Model real developer collaboration patterns

## Decision

- **Language:** Elixir on OTP 28 -- the BEAM VM's actor model natively
  provides process isolation, message passing, and supervision trees.
  These are exactly the primitives AI agent frameworks reinvent in other
  languages.
- **Structure:** Flat OTP application (`mix new --sup`), not umbrella.
  The modules are tightly coupled at this stage; extract to umbrella/poncho
  only when we have concrete deployment separation needs.
- **License:** MIT (open source, public repo at boochtek/praxis)
- **Name:** Praxis -- Greek for "practice put into action," reflecting the
  XP/Kaizen philosophy of learning through doing.

## Consequences

- Elixir's ecosystem for LLM clients is less mature than Python's, so we
  may need to build more adapters ourselves.
- OTP supervision means we get crash recovery for free -- a misbehaving
  agent gets restarted without affecting the session.
- Starting flat means simpler initial development but may require
  restructuring if we extract the LLM client as a standalone library.
