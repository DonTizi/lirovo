#!/usr/bin/env bash
#
# Lirovo quickstart with raw HTTP, no SDK.
#
#   LIROVO_API_KEY=sk_... ./quickstart.sh
#
# Creates a schema, starts a job, then polls until it is done.
set -euo pipefail

: "${LIROVO_API_KEY:?Set LIROVO_API_KEY in your environment}"
API="https://api.lirovo.ai/v1"
AUTH="Authorization: Bearer ${LIROVO_API_KEY}"

# 1. Create a schema.
SCHEMA_ID=$(curl -sS -X POST "${API}/schemas" \
  -H "${AUTH}" -H "Content-Type: application/json" \
  -d '{
    "name": "meeting-decisions",
    "schema": {
      "type": "object",
      "properties": {
        "decisions": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "decision": { "type": "string" },
              "owner": { "type": "string" }
            }
          }
        }
      }
    }
  }' | jq -r '.id')

echo "Schema: ${SCHEMA_ID}"

# 2. Start a job.
JOB_ID=$(curl -sS -X POST "${API}/jobs" \
  -H "${AUTH}" -H "Content-Type: application/json" \
  -d "{\"sourceUri\": \"https://www.youtube.com/watch?v=dQw4w9WgXcQ\", \"schemaId\": \"${SCHEMA_ID}\"}" \
  | jq -r '.id')

echo "Job: ${JOB_ID}"

# 3. Poll until the job leaves the running state.
while :; do
  STATUS=$(curl -sS "${API}/jobs/${JOB_ID}" -H "${AUTH}" | jq -r '.status')
  echo "status: ${STATUS}"
  case "${STATUS}" in
    succeeded|failed|canceled) break ;;
  esac
  sleep 3
done

# 4. Fetch the typed result.
curl -sS "${API}/jobs/${JOB_ID}/result" -H "${AUTH}" | jq .
