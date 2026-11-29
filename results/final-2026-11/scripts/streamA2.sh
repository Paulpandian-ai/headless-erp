#!/usr/bin/env bash
# Timeout/duplicates experiment, Claude and OpenAI (Google blocked: free-tier project). Output dir must be empty.
/workspaces/headless-erp/results/final-2026-11/scripts/f11log.sh claude eval-resilience timeout --clients claude_agent_sdk,openai_agents_sdk --runs 3 --output /workspaces/headless-erp/results/final-2026-11/resilience >> /workspaces/headless-erp/results/final-2026-11/logs/timeout.log 2>&1
echo "timeout exit $? $(date -u +%FT%TZ)" >> /workspaces/headless-erp/results/final-2026-11/logs/streamA.status
