#!/bin/bash
# Two-stage password picker for rbw + wofi
# Stage 1: Select credential
# Stage 2: Choose field to copy/type

# Get list of credentials
ENTRIES=$(rbw list 2>/dev/null)
if [ -z "$ENTRIES" ]; then
    notify-send "rbw" "No entries found. Run 'rbw sync' first."
    exit 1
fi

# Stage 1: Select credential
SELECTED=$(echo "$ENTRIES" | wofi --dmenu --prompt " Select" --cache-file /dev/null)
[ -z "$SELECTED" ] && exit 0

# Get credential details
USERNAME=$(rbw get --field username "$SELECTED" 2>/dev/null)
PASSWORD=$(rbw get "$SELECTED" 2>/dev/null)
TOTP=$(rbw code "$SELECTED" 2>/dev/null)
URI=$(rbw get --field uri "$SELECTED" 2>/dev/null)

# Build menu options (using Nerd Font icons)
MENU=""
[ -n "$USERNAME" ] && MENU+="  Copy username\n  Type username\n"
[ -n "$PASSWORD" ] && MENU+="  Copy password\n  Type password\n"
[ -n "$TOTP" ] && MENU+="  Copy TOTP\n"
[ -n "$USERNAME" ] && [ -n "$PASSWORD" ] && MENU+="  Autofill login\n"
[ -n "$URI" ] && MENU+="  Open URL\n"

# Stage 2: Choose action
ACTION=$(echo -e "$MENU" | wofi --dmenu --prompt "$SELECTED" --cache-file /dev/null)
[ -z "$ACTION" ] && exit 0

case "$ACTION" in
    *"Copy username"*)
        echo -n "$USERNAME" | wl-copy
        notify-send "Copied" "Username for $SELECTED"
        ;;
    *"Type username"*)
        wtype "$USERNAME"
        ;;
    *"Copy password"*)
        echo -n "$PASSWORD" | wl-copy
        notify-send "Copied" "Password for $SELECTED (clears in 30s)"
        (sleep 30 && wl-copy --clear) &
        ;;
    *"Type password"*)
        wtype "$PASSWORD"
        ;;
    *"Copy TOTP"*)
        echo -n "$TOTP" | wl-copy
        notify-send "Copied" "TOTP: $TOTP"
        ;;
    *"Autofill login"*)
        wtype "$USERNAME"
        wtype -k Tab
        wtype "$PASSWORD"
        ;;
    *"Open URL"*)
        xdg-open "$URI" &
        ;;
esac
