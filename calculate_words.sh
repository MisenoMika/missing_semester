#!/usr/bin/env bash
FILTERED=$(tr '[:upper:]' '[:lower:]' < "$1")
echo "most common last 2 words:"
echo "$FILTERED" | sed -E 's/[a-z]+(..)$/\1/' | uniq -c | sort -nr | head -n 10
