#!/usr/bin/env bash
set -euo pipefail

PKGS=(
  com.google.android.youtube
  com.instagram.android
  com.zhiliaoapp.musically
  com.reddit.frontpage
)

disable_pkgs() {
  echo "[FOCUS] Disabling doom apps..."
  for p in "${PKGS[@]}"; do
    adb shell pm disable-user --user 0 "$p" || true
  done
}

enable_pkgs() {
  echo "[FOCUS] Restoring apps..."
  for p in "${PKGS[@]}"; do
    adb shell pm enable "$p" || true
  done
}

case "${1:-}" in
  on)
    disable_pkgs
    ;;
  off)
    enable_pkgs
    ;;
  *m|*h)
    duration="$1"
    if [[ $duration == *m ]]; then
      seconds=$(( ${duration%m} * 60 ))
    elif [[ $duration == *h ]]; then
      seconds=$(( ${duration%h} * 3600 ))
    else
      echo "Use 30m, 60m, 2h etc."
      exit 1
    fi
    disable_pkgs
    echo "[FOCUS] Locked for $duration..."
    sleep "$seconds"
    enable_pkgs
    ;;
  *)
    echo "usage:"
    echo "  ./focus.sh on"
    echo "  ./focus.sh off"
    echo "  ./focus.sh 45m"
    echo "  ./focus.sh 2h"
    exit 1
    ;;
esac
