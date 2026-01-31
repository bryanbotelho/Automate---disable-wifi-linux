#!/usr/bin/env bash
while true; do
  nmcli radio wifi off 2>/dev/null || true
  rfkill block wifi 2>/dev/null || true
  sleep 2
done
