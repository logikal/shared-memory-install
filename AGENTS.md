# Shared Memory Rules

Memory is shared via mcp-memory-service (MCP + HTTP).

## Essentials
- Retrieve before writing
- Store only high-value info
- Do not duplicate
- Memory is advisory, not truth

## When to store
Only if:
- non-obvious
- reusable
- expensive to rediscover
- meaningful failure/constraint
- user explicitly asked

## Do NOT store
- logs
- trivial facts
- temporary state

## Required fields (SHODH)
- name
- description
- source_type
- credibility

## Retrieval required before:
- planning
- repeating advice
- writing memory

## Final rule
Store things you'd be annoyed to rediscover.
