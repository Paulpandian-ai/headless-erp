#!/usr/bin/env bash
# Stream B: Google (gemini-4-argon) matrix, 20 tasks x 2 arms x 3 runs, then its timeout runs. Re-issue to resume.
set -u
/workspaces/headless-erp/results/final-2026-11/scripts/f11log.sh google eval --clients google_adk --servers treatment,control --runs 3 --output /workspaces/headless-erp/results/final-2026-11 --run-id google --resume >> /workspaces/headless-erp/results/final-2026-11/logs/google.log 2>&1
echo "google exit $? $(date -u +%FT%TZ)" >> /workspaces/headless-erp/results/final-2026-11/logs/streamB.status
[ -s /workspaces/headless-erp/results/final-2026-11/resilience-google/timeout_duplicates/raw.jsonl ] || /workspaces/headless-erp/results/final-2026-11/scripts/f11log.sh google eval-resilience timeout --clients google_adk --runs 3 --output /workspaces/headless-erp/results/final-2026-11/resilience-google >> /workspaces/headless-erp/results/final-2026-11/logs/timeout-google.log 2>&1
echo "timeout-google exit $? $(date -u +%FT%TZ)" >> /workspaces/headless-erp/results/final-2026-11/logs/streamB.status
