# 3. Peer Conversation Model

Date: 2026-04-17

## Status

Accepted

## Context

We need to decide how AI agents communicate and coordinate. Two main options:

1. **Subagent hierarchy:** one agent controls the other, delegating tasks.
   Simpler to implement but doesn't model real pair programming.
2. **Peer conversation:** agents communicate as equals with shared context,
   coordinated by a session manager. Models real pair programming but more
   complex.

Real pair programming uses the Driver/Navigator pattern: one person writes
code while the other reviews and guides. They communicate as peers, not in
a command hierarchy. Either can speak up, and they swap roles regularly.

## Decision

Agents communicate as peers through a shared conversation context managed
by a Session GenServer. The session coordinates turn-taking and role
assignments (Driver/Navigator) but does not impose a hierarchy.

- **Driver:** executes bash commands, writes code
- **Navigator:** reviews output, suggests direction, catches mistakes
- Roles rotate at natural breakpoints (test passing, feature complete, etc.)
- Both agents see all bash output and conversation history

## Consequences

- **More authentic collaboration:** models how real developers pair program.
- **Better quality:** navigator catches issues the driver misses, just like
  in human pair programming.
- **More complex coordination:** need turn-taking logic, role management,
  and conflict resolution.
- **Scalable to mob programming:** the peer model extends naturally to N
  agents + humans, unlike a strict hierarchy.
- **Starting with 2 agents:** MVP focuses on a single pair, with the
  architecture supporting future expansion to mob programming.
