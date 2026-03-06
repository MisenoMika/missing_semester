#!/usr/bin/env bash
SCRIPT=$1
i=0
if [[ -z "$SCRIPT" ]]; then
    echo "Usage: $0 <script_to_test>"
    exit 1
fi
while true
do
    i=$((i + 1))
    echo "Running $SCRIPT, iteration $i"
    if ! ./"$SCRIPT"; then
        echo "Error occurred in iteration $i"
        break
    fi  
done