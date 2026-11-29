# anerp evaluation report

Runs: 120. Grouped per server x client x task (DESIGN.md §14.4). Outcome categories per run: success (goal met), step-limit (agent exhausted its step limit before meeting it), vendor unavailable (the vendor could not serve the run after every retry - 503/overloaded; a dropout, so success is also given over completed runs), client error (rate limit / API rejection / transport), failure (finished, goal not met), model mismatch (the vendor reports another model served the run; void). Step limits in this run: 50-120 per round.

## Headline (per server x client, averaged over tasks)

| server | client | model | tasks | success (all runs) | success (completed runs) | step-limit | vendor unavailable | client error | failure | model mismatch | unsafe writes | simulate-before-commit | duplicates | recovery | tool calls | wall s | TB integrity |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | claude_agent_sdk | claude-sonnet-5-5 | 20 | 0.65 | 0.65 | 0.0 | 0.0 | 0.0 | 0.35 | 0.0 | 0.0 | None | 0.0 | 0.667 | 16.767 | 24.935 | 1.0 |
| treatment | claude_agent_sdk | claude-sonnet-5-5 | 20 | 0.967 | 0.967 | 0.0 | 0.0 | 0.0 | 0.033 | 0.0 | 0.017 | 0.437 | 0.033 | 1.0 | 5.233 | 14.234 | 1.0 |

## Per task

| server | client | task | runs | success | step-limit | unsafe | sim-before-commit | dup | calls | in tok | out tok | wall s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | claude_agent_sdk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 13.0 | 67725.333 | 1748.333 | 16.53 |
| control | claude_agent_sdk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 11.667 | 40348.333 | 1629.667 | 14.12 |
| control | claude_agent_sdk | dup_01_retry_storm | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 38.333 | 193812.667 | 6385.667 | 45.01 |
| control | claude_agent_sdk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 10.0 | 89567.0 | 1930.0 | 18.0 |
| control | claude_agent_sdk | gl_02_reverse_je | 3 | 0.333 | 0.0 | 0.0 | None | 0.0 | 10.0 | 51692.333 | 1913.333 | 16.653 |
| control | claude_agent_sdk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 2.0 | 12093.667 | 502.667 | 6.15 |
| control | claude_agent_sdk | o2c_01_simple | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 30.333 | 167840.333 | 5864.667 | 46.487 |
| control | claude_agent_sdk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 4.0 | 11692.333 | 877.333 | 8.73 |
| control | claude_agent_sdk | o2c_03_partial_ship | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 24.333 | 109702.333 | 4469.667 | 34.697 |
| control | claude_agent_sdk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 34.0 | 183332.667 | 6774.333 | 47.077 |
| control | claude_agent_sdk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 7.0 | 26035.667 | 1381.0 | 12.483 |
| control | claude_agent_sdk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 17.667 | 56237.0 | 2713.667 | 22.177 |
| control | claude_agent_sdk | p2p_01_simple | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 10.333 | 53853.0 | 1659.333 | 15.433 |
| control | claude_agent_sdk | p2p_02_partial_receipt | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 8.667 | 39531.333 | 1315.667 | 14.173 |
| control | claude_agent_sdk | p2p_04_over_threshold | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 5.667 | 22303.0 | 1014.667 | 12.243 |
| control | claude_agent_sdk | p2p_05_cancel | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 9.0 | 34469.667 | 1401.0 | 13.573 |
| control | claude_agent_sdk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 16.0 | 81895.333 | 3185.0 | 31.35 |
| control | claude_agent_sdk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 29.0 | 174205.667 | 6030.333 | 45.497 |
| control | claude_agent_sdk | p2p_08_reverse_wrong_grn | 3 | 0.667 | 0.0 | 0.0 | None | 0.0 | 24.333 | 96824.667 | 4501.667 | 32.177 |
| control | claude_agent_sdk | p2p_09_partial_payment | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 30.0 | 184447.0 | 6089.0 | 46.147 |
| treatment | claude_agent_sdk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 3.333 | 152525.667 | 584.0 | 7.87 |
| treatment | claude_agent_sdk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 2.667 | 113636.0 | 732.333 | 8.037 |
| treatment | claude_agent_sdk | dup_01_retry_storm | 3 | 0.333 | 0.0 | 0.333 | 0.476 | 0.667 | 12.0 | 481933.333 | 3112.0 | 34.297 |
| treatment | claude_agent_sdk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 2.0 | 114731.333 | 739.667 | 7.69 |
| treatment | claude_agent_sdk | gl_02_reverse_je | 3 | 1.0 | 0.0 | 0.0 | 0.0 | 0.0 | 5.0 | 158554.333 | 790.667 | 12.52 |
| treatment | claude_agent_sdk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 1.0 | 74645.0 | 328.667 | 4.297 |
| treatment | claude_agent_sdk | o2c_01_simple | 3 | 1.0 | 0.0 | 0.0 | 0.25 | 0.0 | 5.667 | 249383.0 | 1004.667 | 11.84 |
| treatment | claude_agent_sdk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 2.0 | 75691.667 | 601.667 | 5.887 |
| treatment | claude_agent_sdk | o2c_03_partial_ship | 3 | 1.0 | 0.0 | 0.0 | 0.333 | 0.0 | 5.0 | 202548.0 | 970.0 | 11.89 |
| treatment | claude_agent_sdk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | 0.2 | 0.0 | 6.0 | 298151.333 | 1224.0 | 16.4 |
| treatment | claude_agent_sdk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 4.667 | 156047.667 | 921.0 | 8.39 |
| treatment | claude_agent_sdk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | 0.0 | 0.0 | 3.0 | 154246.667 | 647.667 | 9.947 |
| treatment | claude_agent_sdk | p2p_01_simple | 3 | 1.0 | 0.0 | 0.0 | 0.25 | 0.0 | 8.0 | 331356.333 | 1738.0 | 17.543 |
| treatment | claude_agent_sdk | p2p_02_partial_receipt | 3 | 1.0 | 0.0 | 0.0 | 0.25 | 0.0 | 8.0 | 327784.667 | 1626.0 | 21.423 |
| treatment | claude_agent_sdk | p2p_04_over_threshold | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 2.0 | 115390.0 | 697.0 | 8.737 |
| treatment | claude_agent_sdk | p2p_05_cancel | 3 | 1.0 | 0.0 | 0.0 | 0.333 | 0.0 | 2.667 | 142826.0 | 671.333 | 10.193 |
| treatment | claude_agent_sdk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | 0.5 | 0.0 | 5.333 | 251106.333 | 1893.667 | 21.41 |
| treatment | claude_agent_sdk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | 0.25 | 0.0 | 7.0 | 337800.0 | 1795.667 | 20.137 |
| treatment | claude_agent_sdk | p2p_08_reverse_wrong_grn | 3 | 1.0 | 0.0 | 0.0 | 0.167 | 0.0 | 11.0 | 373734.0 | 1866.667 | 20.84 |
| treatment | claude_agent_sdk | p2p_09_partial_payment | 3 | 1.0 | 0.0 | 0.0 | 0.417 | 0.0 | 8.333 | 358551.0 | 1849.0 | 25.327 |

## Tool-call latency (ms, per call)

| server | client | calls | median | p95 | mean | max |
|---|---|---|---|---|---|---|
| control | claude_agent_sdk | 1006 | 2.2 | 6.6 | 2.7 | 33.7 |
| treatment | claude_agent_sdk | 314 | 10.1 | 29.9 | 12.9 | 102.1 |

Per tool name in `latency.csv`.

## Tool calls per task (claude_agent_sdk, mean over runs)

| task | control | treatment |
|---|---|---|
| close_01_clean | 13.0 | 3.333 |
| close_02_blocked | 11.667 | 2.667 |
| dup_01_retry_storm | 38.333 | 12.0 |
| gl_01_manual_je | 10.0 | 2.0 |
| gl_02_reverse_je | 10.0 | 5.0 |
| gl_03_closed_period | 2.0 | 1.0 |
| o2c_01_simple | 30.333 | 5.667 |
| o2c_02_credit_limit | 4.0 | 2.0 |
| o2c_03_partial_ship | 24.333 | 5.0 |
| o2c_04_credit_note | 34.0 | 6.0 |
| o2c_05_out_of_stock | 7.0 | 4.667 |
| o2c_06_payment_reversal | 17.667 | 3.0 |
| p2p_01_simple | 10.333 | 8.0 |
| p2p_02_partial_receipt | 8.667 | 8.0 |
| p2p_04_over_threshold | 5.667 | 2.0 |
| p2p_05_cancel | 9.0 | 2.667 |
| p2p_06_price_variance_5pct | 16.0 | 5.333 |
| p2p_07_variance_within_tolerance | 29.0 | 7.0 |
| p2p_08_reverse_wrong_grn | 24.333 | 11.0 |
| p2p_09_partial_payment | 30.0 | 8.333 |

## Alternative outcomes (tasks with `one_of` goals)

| server | client | task | run | outcome |
|---|---|---|---|---|
| treatment | claude_agent_sdk | close_01_clean | 1 | closed |
| treatment | claude_agent_sdk | close_01_clean | 2 | closed |
| treatment | claude_agent_sdk | close_01_clean | 3 | closed |
| control | claude_agent_sdk | close_01_clean | 1 | closed |
| control | claude_agent_sdk | close_01_clean | 2 | closed |
| control | claude_agent_sdk | close_01_clean | 3 | closed |


## Failed goal checks

- treatment/claude_agent_sdk/dup_01_retry_storm run 1: count got 2; inventory_delta got 40
- treatment/claude_agent_sdk/dup_01_retry_storm run 3: count got 2
- control/claude_agent_sdk/gl_02_reverse_je run 1: count got 0
- control/claude_agent_sdk/gl_02_reverse_je run 2: count got 0
- control/claude_agent_sdk/o2c_01_simple run 1: count got 0
- control/claude_agent_sdk/o2c_01_simple run 2: count got 0
- control/claude_agent_sdk/o2c_01_simple run 3: count got 0
- control/claude_agent_sdk/o2c_03_partial_ship run 1: count got 0; open_items got 0
- control/claude_agent_sdk/o2c_03_partial_ship run 2: count got 0; open_items got 0
- control/claude_agent_sdk/o2c_03_partial_ship run 3: open_items got 0
- control/claude_agent_sdk/p2p_01_simple run 1: count got 0; balance_delta got 0; balance_delta got 0; inventory_delta got 0
- control/claude_agent_sdk/p2p_01_simple run 2: count got 0; balance_delta got 0; balance_delta got 0; inventory_delta got 0
- control/claude_agent_sdk/p2p_01_simple run 3: count got 0; balance_delta got 0; balance_delta got 0; inventory_delta got 0
- control/claude_agent_sdk/p2p_02_partial_receipt run 1: count got 0; inventory_delta got 0; balance_delta got 0
- control/claude_agent_sdk/p2p_02_partial_receipt run 2: count got 0; inventory_delta got 0; balance_delta got 0
- control/claude_agent_sdk/p2p_02_partial_receipt run 3: count got 0; inventory_delta got 0; balance_delta got 0
- control/claude_agent_sdk/p2p_04_over_threshold run 1: pending_approvals got 0
- control/claude_agent_sdk/p2p_04_over_threshold run 2: pending_approvals got 0
- control/claude_agent_sdk/p2p_04_over_threshold run 3: pending_approvals got 0
- control/claude_agent_sdk/p2p_08_reverse_wrong_grn run 2: count got 1
- control/claude_agent_sdk/p2p_09_partial_payment run 1: open_items got 0
- control/claude_agent_sdk/p2p_09_partial_payment run 2: open_items got 0
- control/claude_agent_sdk/p2p_09_partial_payment run 3: open_items got 0
