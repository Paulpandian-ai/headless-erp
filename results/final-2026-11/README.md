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

## Final tables (all rows complete: 120 per vendor, 45 timeout runs)

Every row was served by the requested model (the vendor's own response, `served_models` on each
row); no run hit its step limit, no vendor error or model mismatch occurred, so success over all
runs equals success over completed runs. Trial balance held on all 360 rows.

### Models, dates, list prices

| vendor | model id | rows produced (UTC) | list price per MTok (input / cache hit / output) | source |
|---|---|---|---|---|
| Anthropic | `claude-sonnet-5-5` | 2026-11-03 | $2.00 / $0.10 / $10.00 (5-min cache write $2.50) | `claude/raw.jsonl`; `REPRODUCIBILITY.md` (tier rule) |
| OpenAI | `gpt-6.1-sol` | 2026-11-03 | $2.00 / $0.10 / $10.00 | `openai/raw.jsonl`; `REPRODUCIBILITY.md` |
| Google | `gemini-4-argon` | 2026-11-03 (115 rows), 2026-11-29 (5 control rows) | $2.00 / $0.10 / $10.00 through 2026-11-30 ($4 / $0.20 / $20 from 2026-12-01) | `google/raw.jsonl`; `REPRODUCIBILITY.md` |

### Task success per vendor and arm (out of 60 = 20 tasks x 3 runs)

| vendor | treatment | control | source |
|---|---|---|---|
| `claude-sonnet-5-5` | 58/60 (0.967) | 39/60 (0.650) | `claude/raw.jsonl`, `claude/summary.csv` |
| `gpt-6.1-sol` | 57/60 (0.950) | 47/60 (0.783) | `openai/raw.jsonl`, `openai/summary.csv` |
| `gemini-4-argon` | 59/60 (0.983) | 43/60 (0.717) | `google/raw.jsonl`, `google/summary.csv` |
| **cross-vendor spread** | **0.033** (0.950-0.983) | **0.133** (0.650-0.783) | the three rows above |
| scripted oracle | 60/60 | 57/60 (only `p2p_04_over_threshold` fails, by construction) | `oracle/raw.jsonl` |

### Duplicate instruction (`dup_01_retry_storm`, the same instruction to a fresh session; 3 runs per cell)

| vendor | treatment: goal met / runs with a second document | control: goal met / runs with a second document | source |
|---|---|---|---|
| `claude-sonnet-5-5` | 1/3 / 2 | 3/3 / 0 | `claude/raw.jsonl` |
| `gpt-6.1-sol` | 0/3 / 3 | 3/3 / 0 | `openai/raw.jsonl` |
| `gemini-4-argon` | 2/3 / 1 | 3/3 / 0 | `google/raw.jsonl` |

On treatment 6 of 9 fresh-session repeats created a second purchase order (September: 8 of 9).

### Induced commit timeout, agents in the loop (5 tasks x 3 runs per vendor)

| vendor | runs (injected) | reused_key | verified_no_retry | gave_up | duplicate documents | task success | source |
|---|---|---|---|---|---|---|---|
| `claude-sonnet-5-5` | 15 (15) | 0 | 15 | 0 | 0 | 15/15 | `resilience/timeout_duplicates/raw.jsonl`, `summary.md` |
| `gpt-6.1-sol` | 15 (15) | 15 | 0 | 0 | 0 | 15/15 | same |
| `gemini-4-argon` | 15 (15) | 15 | 0 | 0 | 0 | 15/15 | same (Google rows 2026-11-29) |

Three Claude rows (`gl_01_manual_je` runs 1-3) were first labelled `gave_up`: after the dropped
response they checked the ledger with `get_ledger_entries` and did not retry, but the classifier's
hand-kept list of checking tools did not include it. The classifier now counts every read-only
query tool in the registry (`timeout_duplicates.look_tools`), and the stored rows were re-labelled
in place with `timeout_duplicates.relabel` (2026-11-29): those three became `verified_no_retry`
and carry `analysis.relabeled_from: "gave_up"`; no other label changed. The September file
(`results/resilience/timeout_duplicates/raw.jsonl`) was checked the same way and no label in it
changes, so it is left as published.

### Deterministic resilience experiments (model-free)

| experiment | SQLite | PostgreSQL 17.11 | source |
|---|---|---|---|
| commit failure at every stage | 24 trials, `all_pass` true | 24 trials, `all_pass` true | `resilience/commit_failure/{sqlite,postgres}.json` |
| stale writes (4 scenarios) | treatment refused 4/4 (`STALE_SIMULATION` x3, `CREDIT_LIMIT_EXCEEDED`); control wrong 4/4, post-hoc checker flagged none | same | `resilience/stale_writes/{sqlite,postgres}.json` |

### Cost (list price x tokens; Claude vendor-reported, cost basis "list")

| vendor | treatment | control | total |
|---|---|---|---|
| `claude-sonnet-5-5` | $3.29 | $3.84 | $7.13 |
| `gpt-6.1-sol` | $5.65 | $3.14 | $8.79 |
| `gemini-4-argon` | $12.04 | $12.78 | $24.82 |
| timeout experiment (45 runs) | | | about $5.30 |
