#!/usr/bin/env bash
journalctl -o short-unix --no-pager --since "2026-03-01"| \
rg "systemd\s*\[1\]:\s*(Startup finished|Shutting down)" | \
head -n 10| awk '
/Startup finished/{s=$1}
/Shutting down/{
    d=$1
    if (s && d) {
        r=d-s
        printf "%.2f hours\n", r/3600
        s=0
        d=0
    }
}

'

journalctl --no-pager --since "2 days ago"| \
rg "systemd\s*\[1\]:\s*(Startup finished|Shutting down)" | \
head -n 10