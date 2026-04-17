# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in Praxis, please report it responsibly.

**Do not open a public issue.**

Instead, email security@boochtek.com with:

- A description of the vulnerability
- Steps to reproduce
- Potential impact

We will acknowledge receipt within 48 hours and provide an estimated timeline
for a fix.

## Security Considerations

Praxis executes arbitrary shell commands on behalf of AI agents. This is by
design -- bash is the sole tool interface. When deploying or using Praxis:

- Run agent sessions in sandboxed environments (containers, VMs)
- Limit filesystem and network access appropriately
- Review agent actions before applying to production systems
- Never give agents access to credentials or secrets directly
