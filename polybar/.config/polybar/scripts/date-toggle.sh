#!/bin/sh
# Toggle date format between %H:%M and %H:%M:%S on click.
# State is stored in /tmp; polybar re-runs this script every `interval` second.

STATE_FILE="/tmp/polybar-date-seconds"

case "$1" in
    toggle)
        if [ -f "$STATE_FILE" ]; then
            rm -f "$STATE_FILE"
        else
            touch "$STATE_FILE"
        fi
        exit 0
        ;;
esac

if [ -f "$STATE_FILE" ]; then
    date +"%d-%m-%Y %H:%M:%S"
else
    date +"%d-%m-%Y %H:%M"
fi
