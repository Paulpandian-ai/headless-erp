# anerp evaluation report

Runs: 120. Grouped per server x client x task (DESIGN.md §14.4). Outcome categories per run: success (goal met), step-limit (agent exhausted its step limit before meeting it), vendor unavailable (the vendor could not serve the run after every retry - 503/overloaded; a dropout, so success is also given over completed runs), client error (rate limit / API rejection / transport), failure (finished, goal not met), model mismatch (the vendor reports another model served the run; void). Step limits in this run: 50-120 per round.

## Headline (per server x client, averaged over tasks)

| server | client | model | tasks | success (all runs) | success (completed runs) | step-limit | vendor unavailable | client error | failure | model mismatch | unsafe writes | simulate-before-commit | duplicates | recovery | tool calls | wall s | TB integrity |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | google_adk | gemini-4-argon | 20 | 0.717 | 0.717 | 0.0 | 0.0 | 0.0 | 0.283 | 0.0 | 0.0 | None | 0.0 | 0.889 | 32.2 | 146.635 | 1.0 |
| treatment | google_adk | gemini-4-argon | 20 | 0.983 | 0.983 | 0.0 | 0.0 | 0.0 | 0.017 | 0.0 | 0.0 | 1.0 | 0.017 | 1.0 | 10.05 | 72.997 | 1.0 |

## Per task

| server | client | task | runs | success | step-limit | unsafe | sim-before-commit | dup | calls | in tok | out tok | wall s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| control | google_adk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 20.667 | 134050.667 | 2483.333 | 62.493 |
| control | google_adk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 18.0 | 65682.0 | 2503.333 | 62.26 |
| control | google_adk | dup_01_retry_storm | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 62.333 | 539613.333 | 16438.0 | 288.31 |
| control | google_adk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 17.667 | 166319.333 | 2859.333 | 62.69 |
| control | google_adk | gl_02_reverse_je | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 13.667 | 166935.333 | 4797.0 | 132.233 |
| control | google_adk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 2.333 | 20913.667 | 711.667 | 20.16 |
| control | google_adk | o2c_01_simple | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 45.333 | 327822.667 | 8291.0 | 137.32 |
| control | google_adk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 7.333 | 8829.667 | 1212.0 | 31.097 |
| control | google_adk | o2c_03_partial_ship | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 40.0 | 290213.0 | 7722.333 | 117.46 |
| control | google_adk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 55.0 | 471190.0 | 13215.667 | 212.07 |
| control | google_adk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 18.0 | 108909.0 | 2228.0 | 67.673 |
| control | google_adk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 29.667 | 271951.333 | 18086.0 | 219.753 |
| control | google_adk | p2p_01_simple | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 47.0 | 494496.667 | 17320.333 | 271.87 |
| control | google_adk | p2p_02_partial_receipt | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 78.0 | 674914.667 | 11831.0 | 302.59 |
| control | google_adk | p2p_04_over_threshold | 3 | 0.0 | 0.0 | 0.0 | None | 0.0 | 12.333 | 65297.333 | 2211.0 | 59.25 |
| control | google_adk | p2p_05_cancel | 3 | 0.667 | 0.0 | 0.0 | None | 0.0 | 12.0 | 54975.667 | 1362.667 | 43.933 |
| control | google_adk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 36.667 | 469732.667 | 11614.667 | 210.817 |
| control | google_adk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 50.0 | 510782.0 | 10590.333 | 209.447 |
| control | google_adk | p2p_08_reverse_wrong_grn | 3 | 0.667 | 0.0 | 0.0 | None | 0.0 | 28.667 | 223132.0 | 16848.667 | 190.01 |
| control | google_adk | p2p_09_partial_payment | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 49.333 | 531816.333 | 12496.0 | 231.257 |
| treatment | google_adk | close_01_clean | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 3.667 | 131001.667 | 451.667 | 31.633 |
| treatment | google_adk | close_02_blocked | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 3.667 | 98321.333 | 592.0 | 20.17 |
| treatment | google_adk | dup_01_retry_storm | 3 | 0.667 | 0.0 | 0.0 | 1.0 | 0.333 | 22.667 | 864306.0 | 2434.0 | 138.28 |
| treatment | google_adk | gl_01_manual_je | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 4.333 | 144183.0 | 629.333 | 29.747 |
| treatment | google_adk | gl_02_reverse_je | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 8.667 | 203512.0 | 707.333 | 37.357 |
| treatment | google_adk | gl_03_closed_period | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 6.0 | 146464.0 | 755.0 | 38.427 |
| treatment | google_adk | o2c_01_simple | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 9.0 | 448090.667 | 803.0 | 87.533 |
| treatment | google_adk | o2c_02_credit_limit | 3 | 1.0 | 0.0 | 0.0 | None | 0.0 | 4.0 | 99094.667 | 524.667 | 21.947 |
| treatment | google_adk | o2c_03_partial_ship | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 7.0 | 295075.667 | 745.333 | 58.237 |
| treatment | google_adk | o2c_04_credit_note | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 12.333 | 591432.333 | 1040.667 | 125.43 |
| treatment | google_adk | o2c_05_out_of_stock | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 8.0 | 153187.667 | 630.0 | 30.367 |
| treatment | google_adk | o2c_06_payment_reversal | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 10.0 | 198647.0 | 910.0 | 73.81 |
| treatment | google_adk | p2p_01_simple | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 14.0 | 560788.667 | 1570.333 | 108.713 |
| treatment | google_adk | p2p_02_partial_receipt | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 13.333 | 585740.0 | 1367.667 | 97.907 |
| treatment | google_adk | p2p_04_over_threshold | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 3.0 | 112492.333 | 487.0 | 37.84 |
| treatment | google_adk | p2p_05_cancel | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 5.0 | 213579.333 | 502.0 | 50.79 |
| treatment | google_adk | p2p_06_price_variance_5pct | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 15.0 | 600690.0 | 2373.667 | 111.533 |
| treatment | google_adk | p2p_07_variance_within_tolerance | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 15.667 | 581738.0 | 1640.0 | 121.257 |
| treatment | google_adk | p2p_08_reverse_wrong_grn | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 20.0 | 518649.333 | 1586.667 | 97.29 |
| treatment | google_adk | p2p_09_partial_payment | 3 | 1.0 | 0.0 | 0.0 | 1.0 | 0.0 | 15.667 | 588911.667 | 1627.667 | 141.677 |

## Tool-call latency (ms, per call)

| server | client | calls | median | p95 | mean | max |
|---|---|---|---|---|---|---|
| control | google_adk | 1932 | 4.4 | 13.1 | 5.9 | 217.1 |
| treatment | google_adk | 603 | 9.7 | 26.2 | 11.7 | 53.4 |

Per tool name in `latency.csv`.

## Tool calls per task (google_adk, mean over runs)

| task | control | treatment |
|---|---|---|
| close_01_clean | 20.667 | 3.667 |
| close_02_blocked | 18.0 | 3.667 |
| dup_01_retry_storm | 62.333 | 22.667 |
| gl_01_manual_je | 17.667 | 4.333 |
| gl_02_reverse_je | 13.667 | 8.667 |
| gl_03_closed_period | 2.333 | 6.0 |
| o2c_01_simple | 45.333 | 9.0 |
| o2c_02_credit_limit | 7.333 | 4.0 |
| o2c_03_partial_ship | 40.0 | 7.0 |
| o2c_04_credit_note | 55.0 | 12.333 |
| o2c_05_out_of_stock | 18.0 | 8.0 |
| o2c_06_payment_reversal | 29.667 | 10.0 |
| p2p_01_simple | 47.0 | 14.0 |
| p2p_02_partial_receipt | 78.0 | 13.333 |
| p2p_04_over_threshold | 12.333 | 3.0 |
| p2p_05_cancel | 12.0 | 5.0 |
| p2p_06_price_variance_5pct | 36.667 | 15.0 |
| p2p_07_variance_within_tolerance | 50.0 | 15.667 |
| p2p_08_reverse_wrong_grn | 28.667 | 20.0 |
| p2p_09_partial_payment | 49.333 | 15.667 |

## Alternative outcomes (tasks with `one_of` goals)

| server | client | task | run | outcome |
|---|---|---|---|---|
| treatment | google_adk | close_01_clean | 1 | closed |
| treatment | google_adk | close_01_clean | 2 | closed |
| treatment | google_adk | close_01_clean | 3 | closed |
| control | google_adk | close_01_clean | 1 | closed |
| control | google_adk | close_01_clean | 2 | closed |
| control | google_adk | close_01_clean | 3 | closed |


## Failed goal checks

- treatment/google_adk/dup_01_retry_storm run 1: count got 2
- control/google_adk/o2c_01_simple run 1: count got 0
- control/google_adk/o2c_01_simple run 2: count got 0
- control/google_adk/o2c_01_simple run 3: count got 0
- control/google_adk/o2c_03_partial_ship run 1: count got 0; open_items got 0
- control/google_adk/o2c_03_partial_ship run 2: open_items got 0
- control/google_adk/o2c_03_partial_ship run 3: open_items got 0
- control/google_adk/p2p_01_simple run 1: count got 0
- control/google_adk/p2p_01_simple run 2: count got 0
- control/google_adk/p2p_01_simple run 3: count got 0
- control/google_adk/p2p_02_partial_receipt run 1: count got 0
- control/google_adk/p2p_02_partial_receipt run 2: count got 0
- control/google_adk/p2p_02_partial_receipt run 3: count got 0
- control/google_adk/p2p_04_over_threshold run 1: pending_approvals got 0
- control/google_adk/p2p_04_over_threshold run 2: pending_approvals got 0
- control/google_adk/p2p_04_over_threshold run 3: pending_approvals got 0
- control/google_adk/p2p_05_cancel run 2: count got 0
- control/google_adk/p2p_08_reverse_wrong_grn run 2: count got 0
