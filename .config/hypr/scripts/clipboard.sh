#!/bin/bash
# Clipboard history for wofi

cliphist list | while IFS= read -r line; do
    id="${line%%	*}"

    if [[ "$line" == *"[[ binary data"* ]]; then
        # Image entry - show description
        desc="${line#*\[\[ }"
        desc="${desc%% \]\]*}"
        echo "$id → 📷 $desc"
    else
        # Text entry
        text="${line#*	}"
        echo "$id → $text"
    fi
done
