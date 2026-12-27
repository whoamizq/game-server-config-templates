#!/usr/bin/env bash
# Minecraft Paper / Purpur startup script with Aikar's G1GC flags (6 GB heap -> reserve >= 8 GB host RAM)
# Calculate heap & switch to Java 21 GenZGC / Forge user_jvm_args.txt:
# https://servercfghub.com/tools/minecraft-ram-jvm-generator

trap 'exit 0' INT TERM

while true; do
  java -Xms6G -Xmx6G \
    -XX:+UseG1GC \
    -XX:+ParallelRefProcEnabled \
    -XX:MaxGCPauseMillis=200 \
    -XX:+UnlockExperimentalVMOptions \
    -XX:+DisableExplicitGC \
    -XX:+AlwaysPreTouch \
    -XX:G1NewSizePercent=30 \
    -XX:G1MaxNewSizePercent=40 \
    -XX:G1HeapRegionSize=8M \
    -XX:G1ReservePercent=20 \
    -XX:G1HeapWastePercent=5 \
    -XX:G1MixedGCCountTarget=4 \
    -XX:InitiatingHeapOccupancyPercent=15 \
    -XX:G1MixedGCLiveThresholdPercent=90 \
    -XX:G1RSetUpdatingPauseTimePercent=5 \
    -XX:SurvivorRatio=32 \
    -XX:+PerfDisableSharedMem \
    -XX:MaxTenuringThreshold=1 \
    -Dusing.aikars.flags=https://mcflags.emc.gs \
    -Daikars.new.flags=true \
    -jar paper.jar --nogui
  EXIT_CODE=$?
  echo "Server exited with code ${EXIT_CODE}. Restarting in 5 seconds (Ctrl+C to abort)..."
  sleep 5 || break
done
