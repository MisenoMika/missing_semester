#!/usr/bin/env bash
journalctl --no-pager -o short-unix --since "2 days ago"| \
sed 's_.*systemd\[1\]: __' | \
rg "systemd\s*\[1\]:\s*(Startup finished|Shutting down)" | \
head -n 10