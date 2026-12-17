#!/bin/bash
# SHIFT-6: Manager builds and publishes the weekly schedule (work in progress)
# Overlap check: a staff member cannot have two shifts at the same time.

overlaps() {
  # $1=start1 $2=end1 $3=start2 $4=end2 (epoch seconds)
  [ "$1" -lt "$4" ] && [ "$3" -lt "$2" ]
}

publish_week() {
  echo "POST /api/weeks/$1/publish"  # TODO: waits for SHIFT-25 timezone fix
}
