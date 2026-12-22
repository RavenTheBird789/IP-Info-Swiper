#!/usr/bin/env bash
shopt -s nullglob   # skip the loop if nothing matches

for f in ip_addr_info*.txt; do
    if [[ -f $f && $f =~ ^ip_addr_info[1-9][0-9]*\.txt$ ]]; then
        rm -- "$f" && echo "Deleted $f"
    fi
done