#!/usr/bin/env bash
# usage: f11.sh <db-suffix|sqlite> <anerp args...>   - runs from the clean clone, scrubbed env
db=$1; shift
cd /workspaces/retest-main
dburl=""; [ "$db" != sqlite ] && dburl="postgresql+psycopg://anerp:anerp@127.0.0.1:5432/anerp_f11_$db"
exec env -i HOME="$HOME" PATH="/workspaces/retest-main/.venv/bin:$PATH" PYTHONUNBUFFERED=1 \
  ${dburl:+ANERP_EVAL_DATABASE_URL=$dburl} \
  ANTHROPIC_API_KEY="$ANTHROPIC_API_KEY" OPENAI_API_KEY="$OPENAI_API_KEY" GOOGLE_API_KEY="$GOOGLE_API_KEY" \
  ANERP_ANTHROPIC_MODEL=claude-sonnet-5-5 ANERP_OPENAI_MODEL=gpt-6.1-sol ANERP_GOOGLE_MODEL=gemini-4-argon \
  ANERP_EVAL_STEP_FACTOR=5 \
  ANERP_GOOGLE_ADK_PYTHON=/workspaces/retest-main/.venv-adk/bin/python \
  uv run --all-extras --frozen python /workspaces/headless-erp/results/final-2026-11/scripts/anerp_logged.py "$@"
