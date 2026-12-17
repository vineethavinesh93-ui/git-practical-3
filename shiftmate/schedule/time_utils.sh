#!/bin/bash
# SHIFT-25: show shift times in the restaurant's real timezone (handles DST)
# Before: fixed +2h offset -> shifts were 1 hour off after the DST change.

RESTAURANT_TZ="Europe/Riga"

# Usage: to_local "2026-03-29T07:00:00Z"
to_local() {
  TZ="$RESTAURANT_TZ" date -d "$1" +"%Y-%m-%d %H:%M"
}
