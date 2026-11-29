# results/final-2026-11/

The November 2026 re-test: the full matrix (3 vendors x 2 arms x 20 tasks x 3 runs) on each
vendor's price-matched mid-tier model, the scripted oracle on both arms, and the three resilience
experiments. Model choice, prices and the tier rule: `REPRODUCIBILITY.md`, "Tier matching for the
2026-11 re-test".

Every run was produced from a clean clone of `main` at `e4895f9` (PRs #19 and #20: served-model
recording and `model_mismatch`, `step_limit` with the trace kept on the Claude SDK, `--resume`,
`claude-agent-sdk` 0.2.177 / Claude Code 2.1.317), in a scrubbed environment (`scripts/f11.sh`),
against PostgreSQL 17.11 on loopback in a GitHub Codespace (2 cores), one database per stream.
Step limit: `ANERP_EVAL_STEP_FACTOR=5` on every vendor and both arms (50-120 per round).

| directory | what | models | rows | dates (UTC) |
|---|---|---|---|---|
| `oracle/` | scripted oracle, both arms | none | 120 | 2026-11-03 |
| `claude/` | matrix, both arms | `claude-sonnet-5-5` | 120 | 2026-11-03 |
| `openai/` | matrix, both arms | `gpt-6.1-sol` | 120 | 2026-11-03 |
| `google/` | matrix, both arms | `gemini-4-argon` | 120 (115 on 2026-11-03; 5 control rows completed 2026-11-29 with `--resume`) | 2026-11-03, 2026-11-29 |
| `resilience/commit_failure/` | commit failure at every stage, SQLite and Postgres | none | 24 trials each | 2026-11-03 |
| `resilience/stale_writes/` | scripted stale writes, SQLite and Postgres | none | 8 trials each | 2026-11-03 |
| `resilience/timeout_duplicates/` | induced commit timeout, agents in the loop | Claude, OpenAI (2026-11-03); Google (2026-11-29) | 45 | 2026-11-03, 2026-11-29 |
| `scripts/` | the exact launch scripts (env-var names only, no values) | | | |
| `logs/` | harness logs and stream status (start, exits, each resume after a Codespace stop) | | | |

Runs were interrupted by Codespace idle stops (2026-11-03 ~18:50, ~20:30-20:42, ~23:11) and
completed with `anerp eval --resume`, which runs only the missing (server, client, task, run)
cells; `logs/streamB.status` records each resume. A stop loses at most the run in progress, which
is re-run from a fresh kernel.

Final tables: below once the Google completion has finished.
