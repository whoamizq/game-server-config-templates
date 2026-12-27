#!/usr/bin/env bash
# Valheim Dedicated Server startup script with Co-op World Modifiers
# Customize flags visually: https://servercfghub.com/tools/valheim-server-script-generator

export templdpath=$LD_LIBRARY_PATH
export LD_LIBRARY_PATH=./linux64:$LD_LIBRARY_PATH
export SteamAppId=892970

echo "Starting Valheim dedicated server... Press Ctrl+C to stop."
./valheim_server.x86_64 -nographics -batchmode \
  -name "My Valheim Co-op Server" \
  -port 2456 \
  -world "DedicatedWorld" \
  -password "ChangeMe99" \
  -public 1 \
  -modifier resources muchmore \
  -modifier portals casual \
  -setkey playerevents

export LD_LIBRARY_PATH=$templdpath
