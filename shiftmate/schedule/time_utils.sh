#!/bin/bash
# SHIFT-25 use restaurant timezone, fixed offset broke DST

RESTAURANT_TZ="Europe/Riga"

to_local() {
  TZ="$RESTAURANT_TZ" date -d "$1" +"%Y-%m-%d %H:%M"
}
