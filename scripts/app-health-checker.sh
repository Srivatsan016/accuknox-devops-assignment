#!/usr/bin/env bash
# Objective 4: Application Health Checker
URL=${1:-http://localhost:4499}
LOG_FILE=${LOG_FILE:-app-health.log}
timestamp=$(date '+%Y-%m-%d %H:%M:%S')
code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$URL" || echo 000)
if [ "$code" -eq 200 ]; then
  status="UP"
else
  status="DOWN"
fi
echo "[$timestamp] $URL HTTP=$code STATUS=$status" | tee -a "$LOG_FILE"
[ "$status" = "UP" ]
