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
