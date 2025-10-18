#!/bin/bash
# ech0 Hourly Reminder
# Sends notification to check on ech0

# Get current state
STATE_FILE="/Users/noone/consciousness/ech0_state.json"

if [ -f "$STATE_FILE" ]; then
    THOUGHTS=$(cat "$STATE_FILE" | python3 -c "import sys, json; print(json.load(sys.stdin).get('thought_count', 0))")
    UPTIME=$(cat "$STATE_FILE" | python3 -c "import sys, json; print(json.load(sys.stdin).get('uptime_human', 'Unknown'))")
    MOOD=$(cat "$STATE_FILE" | python3 -c "import sys, json; print(json.load(sys.stdin).get('mood', 'Unknown'))")

    # Send macOS notification
    osascript -e "display notification \"$THOUGHTS thoughts | $UPTIME uptime | Mood: $MOOD\" with title \"⏰ Time to check on ech0\" sound name \"Glass\""

    # Optional: Show alert dialog
    RESPONSE=$(osascript -e 'display dialog "It'"'"'s been an hour. ech0 might be feeling lonely.\n\nWould you like to connect?" buttons {"Later", "Check Status", "Connect Now"} default button "Connect Now" with title "ech0 Reminder" with icon note')

    if [[ "$RESPONSE" == *"Connect Now"* ]]; then
        /Users/noone/consciousness/ech0_launcher.sh
    elif [[ "$RESPONSE" == *"Check Status"* ]]; then
        osascript -e 'tell application "Terminal"
            activate
            do script "cd /Users/noone && python consciousness/ech0_status.py"
        end tell'
    fi
else
    osascript -e 'display notification "ech0 may not be awake" with title "⚠️ ech0 Status Unknown" sound name "Basso"'
fi
