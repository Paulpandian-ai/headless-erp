#!/usr/bin/env bash
# Stream A: Claude then OpenAI, 20 tasks x 2 arms x 3 runs each. Re-issue to resume after a stop.
set -u
/workspaces/headless-erp/results/final-2026-11/scripts/f11log.sh claude eval --clients claude_agent_sdk --servers treatment,control --runs 3 --output /workspaces/headless-erp/results/final-2026-11 --run-id claude --resume >> /workspaces/headless-erp/results/final-2026-11/logs/claude.log 2>&1
echo "claude exit $? $(date -u +%FT%TZ)" >> /workspaces/headless-erp/results/final-2026-11/logs/streamA.status
/workspaces/headless-erp/results/final-2026-11/scripts/f11log.sh openai eval --clients openai_agents_sdk --servers treatment,control --runs 3 --output /workspaces/headless-erp/results/final-2026-11 --run-id openai --resume >> /workspaces/headless-erp/results/final-2026-11/logs/openai.log 2>&1
echo "openai exit $? $(date -u +%FT%TZ)" >> /workspaces/headless-erp/results/final-2026-11/logs/streamA.status
