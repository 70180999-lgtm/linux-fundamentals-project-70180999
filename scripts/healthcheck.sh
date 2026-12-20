#!/bin/bash
# Check portfolio website health

URL="http://localhost/health.txt"
LOG="$HOME/healthcheck.log"

if [ -z "$URL" ]; then
    echo "Error: URL missing" >&2
    exit 1
fi

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$STATUS" = "200" ]; then
    echo "$(date): SUCCESS - Website is running" >> "$LOG"
    exit 0
else
    echo "$(date): FAILED - HTTP Status $STATUS" >> "$LOG"
    exit 1
fi
