#!/usr/bin/env bash
if [[ ! -d "/tmp/missing/html_files" ]]; then
    cd /tmp/missing || exit
    mkdir html_files
    cd html_files||exit
    touch {1..20}.html
    fd . --print0 | xargs -0 tar -cf html_files.tar
else 
    echo "Dir html_files existed"
fi