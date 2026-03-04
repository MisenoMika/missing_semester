#!/usr/bin/env bash
# This script is used to run the semester 1 code
if [ ! -d "/tmp/missing" ]; then
    mkdir -p /tmp/missing
    touch /tmp/missing/semester1
    printf ' #!/bin/sh' > /tmp/missing/semester1
    printf "\ncurl --head --silent https://missing.csail.mit.edu\n" >> /tmp/missing/semester1
    chmod +x /tmp/missing/semester1
    /tmp/missing/semester1
    echo "Created /tmp/missing/semester1"
else
    printf "/tmp/missing/ already exists\n now running /tmp/missing/semester1\n"
    /tmp/missing/semester1 | rg "last-modified">> /tmp/missing/semester1.log
    printf "\n" >> /tmp/missing/semester1.log
fi