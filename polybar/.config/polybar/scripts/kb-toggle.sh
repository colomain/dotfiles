#!/bin/sh
# Toggle keyboard layout between us and es with one click.
# No args: print current layout (for the bar).
# toggle:   switch to the other layout.

LAYOUT=$(setxkbmap -query | awk '/^layout:/{print $2}')

case "$1" in
    toggle)
        if [ "$LAYOUT" = "us" ]; then
            sh ~/bin/skb_es
        else
            sh ~/bin/skb_us
        fi
        ;;
    *)
        if [ "$LAYOUT" = "us" ]; then
            echo "US"
        else
            echo "ES"
        fi
        ;;
esac
