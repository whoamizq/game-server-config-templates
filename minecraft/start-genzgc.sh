#!/usr/bin/env bash
# Minecraft Java 21+ Generational ZGC startup script (sub-millisecond GC pauses)
# Best for 10–32 GB heap on 6+ CPU threads (reserve >= 3 GB extra host RAM for OS).
# On smaller 2–4 vCPU / <= 10 GB VPS instances, use start-aikar.sh instead.
# Note: On Java 24+, -XX:+ZGenerational is default and can be omitted.
# Visual calculator: https://servercfghub.com/tools/minecraft-ram-jvm-generator

trap 'exit 0' INT TERM

while true; do
  java -Xms12G -Xmx12G \
    -XX:+UseZGC \
    -XX:+ZGenerational \
    -XX:+AlwaysPreTouch \
    -XX:+DisableExplicitGC \
    -XX:+PerfDisableSharedMem \
    -jar paper.jar --nogui
  EXIT_CODE=$?
  echo "Server exited with code ${EXIT_CODE}. Restarting in 5 seconds (Ctrl+C to abort)..."
  sleep 5 || break
done
