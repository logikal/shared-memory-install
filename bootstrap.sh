#!/usr/bin/env bash
set -e

mkdir -p docs templates/claude-code templates/codex templates/agent-steering scripts

########################################
# README
########################################
cat << 'README' > README.md
# shared-memory-install

Bootstrap repo for shared agent memory using mcp-memory-service.

## Replace these before use

- https://mcp-memory-service.tail6a522.ts.net/mcp
- https://mcp-memory-service.tail6a522.ts.net

## Structure

- AGENTS.md → short rules
- docs/shared-memory-spec.md → full spec
- templates → configs for agents
- scripts → install helpers

## Model

mcp-memory-service = shared memory plane  
this repo = install + policy layer
README

########################################
# AGENTS.md (short rules)
########################################
cat << 'AGENTS' > AGENTS.md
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
AGENTS

########################################
# FULL SPEC
########################################
cat << 'SPEC' > docs/shared-memory-spec.md
# Shared Memory Spec (SHODH-aligned)

## Core fields
- name
- description
- source_type
- credibility
- quality_score
- episode_id
- sequence_number
- preceding_memory_id

## Source types
user | agent_observation | tool_output | inference | summary

## Credibility
1.0 = direct truth
0.5 = inference
<0.3 = speculative

## Rules
- retrieve before write
- no duplication
- no silent overwrite
- memory is advisory

## Store only if:
- non-obvious
- reusable
- costly to rediscover

## Anti-patterns
- chat residue
- logs
- generic advice

## Final rule
Store things you'd be annoyed to rediscover.
SPEC

########################################
# CLAUDE TEMPLATE
########################################
cat << 'CLAUDE' > templates/claude-code/managed-mcp.json
{
  "mcpServers": {
    "shared-memory": {
      "transport": "http",
      "url": "https://mcp-memory-service.tail6a522.ts.net/mcp"
    }
  }
}
CLAUDE

########################################
# CODEX TEMPLATE
########################################
cat << 'CODEX' > templates/codex/config.toml
[mcp_servers.shared-memory]
transport = "http"
url = "https://mcp-memory-service.tail6a522.ts.net/mcp"
CODEX

########################################
# STEERING SNIPPET
########################################
cat << 'STEER' > templates/agent-steering/shared-memory-rules.md
Use shared memory via MCP.

- retrieve before write
- store only non-obvious reusable info
- avoid duplication
- verify before acting
STEER

########################################
# INSTALL SCRIPTS
########################################
cat << 'SCRIPT1' > scripts/install-claude-code.sh
#!/usr/bin/env bash
claude mcp add --transport http shared-memory https://mcp-memory-service.tail6a522.ts.net/mcp
SCRIPT1

cat << 'SCRIPT2' > scripts/install-codex.sh
#!/usr/bin/env bash
echo "Add this to ~/.codex/config.toml:"
echo ""
cat templates/codex/config.toml
SCRIPT2

chmod +x scripts/*.sh

echo "Done."
