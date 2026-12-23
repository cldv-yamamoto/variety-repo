#!/usr/bin/env bash
total=30
for i in $(seq 0 "$total"); do
  filled=$((i * 100 / total / 4))
  printf '\r[%-25s] %3d%%' "$(printf '#%.0s' $(seq 1 "$filled"))" $((i * 100 / total))
  sleep 0.05
done
echo
