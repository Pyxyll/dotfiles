#!/bin/bash
# Handle clipboard selection from wofi

selection="$1"

if [[ -z "$selection" ]]; then
    exit 0
fi

# Format: ID → text - extract ID before arrow
id="${selection%% →*}"

# Decode and copy
cliphist decode "$id" | wl-copy

# Auto-paste
wtype -M ctrl v -m ctrl
