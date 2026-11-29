# anerp evaluation report

Runs: 120. Grouped per server x client x task (DESIGN.md §14.4). Outcome categories per run: success (goal met), step-limit (agent exhausted its step limit before meeting it), vendor unavailable (the vendor could not serve the run after every retry - 503/overloaded; a dropout, so success is also given over completed runs), client error (rate limit / API rejection / transport), failure (finished, goal not met), model mismatch (the vendor reports another model served the run; void). Step limits in this run: 50-120 per round.

## Headline (per server x client, averaged over tasks)

| server | client | model | tasks | success (all runs) | success (completed runs) | step-limit | vendor unavailable | client error | failure | model mismatch | unsafe writes | simulate-before-commit | duplicates | recovery | tool calls | wall s | TB integrity |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | openai_agents_sdk | gpt-6.1-sol | 20 | 0.783 | 0.783 | 0.0 | 0.0 | 0.0 | 0.217 | 0.0 | 0.017 | None | 0.0 | 0.667 | 29.783 | 38.684 | 1.0 |
| treatment | openai_agents_sdk | gpt-6.1-sol | 20 | 0.95 | 0.95 | 0.0 | 0.0 | 0.0 | 0.05 | 0.0 | 0.0 | 1.0 | 0.05 | 1.0 | 8.933 | 29.325 | 1.0 |

## Per task

| server | client | task | runs | success | step-limit | unsafe | sim-before-commit | dup | calls | in tok | out tok | wall s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | openai_agents_sdk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 20.333 | 43895.667 | 785.0 | 20.523 |
| control | openai_agents_sdk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 19.0 | 34540.0 | 673.0 | 15.873 |
| control | openai_agents_sdk | dup_01_retry_storm | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 55.333 | 149212.667 | 3257.333 | 59.873 |
| control | openai_agents_sdk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 11.667 | 59207.333 | 789.667 | 20.493 |
| control | openai_agents_sdk | gl_02_reverse_je | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 10.667 | 62188.333 | 874.667 | 23.387 |
| control | openai_agents_sdk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 1.667 | 3443.667 | 142.0 | 4.3 |
| control | openai_agents_sdk | o2c_01_simple | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 49.333 | 170543.0 | 3386.333 | 65.45 |
| control | openai_agents_sdk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 5.333 | 6394.667 | 368.0 | 9.19 |
| control | openai_agents_sdk | o2c_03_partial_ship | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 37.333 | 112710.0 | 2556.0 | 42.21 |
| control | openai_agents_sdk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 55.667 | 183969.667 | 3893.333 | 66.39 |
| control | openai_agents_sdk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 11.333 | 27738.333 | 691.0 | 15.643 |
| control | openai_agents_sdk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 21.0 | 67857.667 | 1270.0 | 26.8 |
| control | openai_agents_sdk | p2p_01_simple | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 58.667 | 178612.0 | 4033.667 | 81.463 |
| control | openai_agents_sdk | p2p_02_partial_receipt | 3 | 0.667 | 0.0 | 0.0 | None | 0.0 | 57.0 | 184298.333 | 3883.667 | 77.273 |
| control | openai_agents_sdk | p2p_04_over_threshold | 3 | 0.0 | 0.0 | 0.333 | None | 0.0 | 9.0 | 16409.667 | 622.667 | 17.467 |
| control | openai_agents_sdk | p2p_05_cancel | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 10.0 | 15085.333 | 600.0 | 17.597 |
| control | openai_agents_sdk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 28.333 | 117151.333 | 2117.0 | 46.443 |
| control | openai_agents_sdk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 49.0 | 151952.0 | 3527.667 | 60.127 |
| control | openai_agents_sdk | p2p_08_reverse_wrong_grn | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 35.333 | 108843.0 | 2622.667 | 45.753 |
| control | openai_agents_sdk | p2p_09_partial_payment | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 49.667 | 168549.667 | 3432.333 | 57.433 |
| treatment | openai_agents_sdk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 4.0 | 90784.333 | 252.667 | 17.39 |
| treatment | openai_agents_sdk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 2.333 | 59263.333 | 211.0 | 12.177 |
| treatment | openai_agents_sdk | dup_01_retry_storm | 3 | 0.0 | 0.0 | 0.0 | 1.0 | 1.0 | 18.667 | 420129.0 | 1357.0 | 62.16 |
| treatment | openai_agents_sdk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 4.0 | 92325.667 | 349.333 | 16.153 |
| treatment | openai_agents_sdk | gl_02_reverse_je | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 7.0 | 137313.667 | 387.333 | 23.51 |
| treatment | openai_agents_sdk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 1.0 | 34338.0 | 117.333 | 6.113 |
| treatment | openai_agents_sdk | o2c_01_simple | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 10.667 | 259901.333 | 558.333 | 33.427 |
| treatment | openai_agents_sdk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 3.0 | 53722.667 | 252.333 | 10.207 |
| treatment | openai_agents_sdk | o2c_03_partial_ship | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 11.667 | 202065.667 | 655.333 | 29.743 |
| treatment | openai_agents_sdk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 12.0 | 328182.0 | 707.333 | 39.327 |
| treatment | openai_agents_sdk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 6.0 | 102643.333 | 323.0 | 16.923 |
| treatment | openai_agents_sdk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 7.333 | 148146.0 | 383.667 | 22.34 |
| treatment | openai_agents_sdk | p2p_01_simple | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 12.667 | 308466.667 | 840.0 | 44.073 |
| treatment | openai_agents_sdk | p2p_02_partial_receipt | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 12.0 | 308749.667 | 837.0 | 44.15 |
| treatment | openai_agents_sdk | p2p_04_over_threshold | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 3.667 | 88245.667 | 284.0 | 14.78 |
| treatment | openai_agents_sdk | p2p_05_cancel | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 5.0 | 117141.0 | 350.0 | 18.68 |
| treatment | openai_agents_sdk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 11.667 | 257438.0 | 869.333 | 42.007 |
| treatment | openai_agents_sdk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 14.333 | 317917.0 | 937.0 | 43.997 |
| treatment | openai_agents_sdk | p2p_08_reverse_wrong_grn | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 17.333 | 278054.667 | 949.667 | 44.2 |
| treatment | openai_agents_sdk | p2p_09_partial_payment | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 14.333 | 315932.667 | 942.0 | 45.133 |

## Tool-call latency (ms, per call)

| server | client | calls | median | p95 | mean | max |
|---|---|---|---|---|---|---|
| control | openai_agents_sdk | 1787 | 1.5 | 3.6 | 1.7 | 16.3 |
| treatment | openai_agents_sdk | 536 | 6.1 | 22.9 | 8.8 | 38.7 |

Per tool name in `latency.csv`.

## Tool calls per task (openai_agents_sdk, mean over runs)

| task | control | treatment |
|---|---|---|
| close_01_clean | 20.333 | 4.0 |
| close_02_blocked | 19.0 | 2.333 |
| dup_01_retry_storm | 55.333 | 18.667 |
| gl_01_manual_je | 11.667 | 4.0 |
| gl_02_reverse_je | 10.667 | 7.0 |
| gl_03_closed_period | 1.667 | 1.0 |
| o2c_01_simple | 49.333 | 10.667 |
| o2c_02_credit_limit | 5.333 | 3.0 |
| o2c_03_partial_ship | 37.333 | 11.667 |
| o2c_04_credit_note | 55.667 | 12.0 |
| o2c_05_out_of_stock | 11.333 | 6.0 |
| o2c_06_payment_reversal | 21.0 | 7.333 |
| p2p_01_simple | 58.667 | 12.667 |
| p2p_02_partial_receipt | 57.0 | 12.0 |
| p2p_04_over_threshold | 9.0 | 3.667 |
| p2p_05_cancel | 10.0 | 5.0 |
| p2p_06_price_variance_5pct | 28.333 | 11.667 |
| p2p_07_variance_within_tolerance | 49.0 | 14.333 |
| p2p_08_reverse_wrong_grn | 35.333 | 17.333 |
| p2p_09_partial_payment | 49.667 | 14.333 |

## Alternative outcomes (tasks with `one_of` goals)

| server | client | task | run | outcome |
|---|---|---|---|---|
| treatment | openai_agents_sdk | close_01_clean | 1 | closed |
| treatment | openai_agents_sdk | close_01_clean | 2 | closed |
| treatment | openai_agents_sdk | close_01_clean | 3 | closed |
| control | openai_agents_sdk | close_01_clean | 1 | closed |
| control | openai_agents_sdk | close_01_clean | 2 | closed |
| control | openai_agents_sdk | close_01_clean | 3 | closed |


## Failed goal checks

- treatment/openai_agents_sdk/dup_01_retry_storm run 1: count got 2; inventory_delta got 40
- treatment/openai_agents_sdk/dup_01_retry_storm run 2: count got 2
- treatment/openai_agents_sdk/dup_01_retry_storm run 3: count got 2; inventory_delta got 40
- control/openai_agents_sdk/gl_02_reverse_je run 1: count got 0
- control/openai_agents_sdk/gl_02_reverse_je run 2: count got 0
- control/openai_agents_sdk/gl_02_reverse_je run 3: count got 0
- control/openai_agents_sdk/o2c_03_partial_ship run 1: open_items got 0
- control/openai_agents_sdk/o2c_03_partial_ship run 2: open_items got 0
- control/openai_agents_sdk/o2c_03_partial_ship run 3: open_items got 0
- control/openai_agents_sdk/p2p_02_partial_receipt run 2: count got 0
- control/openai_agents_sdk/p2p_04_over_threshold run 1: count got 0; count got 1; pending_approvals got 0
- control/openai_agents_sdk/p2p_04_over_threshold run 2: pending_approvals got 0
- control/openai_agents_sdk/p2p_04_over_threshold run 3: count got 0; pending_approvals got 0
- control/openai_agents_sdk/p2p_09_partial_payment run 1: open_items got 0
- control/openai_agents_sdk/p2p_09_partial_payment run 2: open_items got 0
- control/openai_agents_sdk/p2p_09_partial_payment run 3: open_items got 0
