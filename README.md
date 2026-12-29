# Game Server Config Templates (Docker, INI, JSON, JVM & Linux Ops)

Syntax-checked starter configs, Docker Compose v2 stacks, JVM startup scripts, and hardened Linux ops templates for self-hosting dedicated survival and sandbox game servers.

## What Makes These Templates Different

Every file here is built around real 2026 dedicated-server gotchas:

- **Windrose dual-JSON sync**: `ServerDescription.json` and `WorldDescription.json` ship with matching `WorldIslandId` / `IslandId` and properly escaped Unreal `WDS.Parameter` GameplayTag keys.
- **Docker RCON bound to `127.0.0.1`**: Docker writes `iptables PREROUTING` rules directly and bypasses UFW for published ports, so admin/RCON ports stay on loopback only.
- **Enshrouded Custom preset + nanoseconds**: Sets `"gameSettingsPreset": "Custom"` so sliders actually apply, uses nanosecond day/night durations, and targets the single UDP `15637` port.
- **Project Zomboid Build 41 vs Build 42**: Documents the Build 42 `\ModID` leading-backslash syntax alongside `WorkshopItems` pairing and `Map=` load order.
- **Minecraft Java 21+ GenZGC & Forge args**: Includes both Aikar's G1GC and Generational ZGC scripts (without `set -e`, which breaks crash-restart loops) plus `user_jvm_args.txt` for Forge/NeoForge 1.20+.
- **Zero-lag Linux ops**: Non-root `systemd` unit with `LimitNOFILE=100000` and a `nice -n 19 ionice -c3` world backup script ready for cron and off-site `rclone` sync.

---

## Templates & Free Browser Generators

Need to tweak sliders, sync IDs, or import an existing config without hand-editing syntax? Every template pairs with a free, no-login, 100% browser-side generator on **[ServerCfg](https://servercfghub.com/tools)**:

| Game / Area | Repo Template(s) | Free Browser Generator | Illustrated Guide |
| :--- | :--- | :--- | :--- |
| **Windrose** | [`windrose/ServerDescription.json`](windrose/ServerDescription.json)<br>[`windrose/WorldDescription.json`](windrose/WorldDescription.json) | [Windrose Dual-JSON Generator](https://servercfghub.com/tools/windrose-server-config-generator) | — |
| **Valheim** | [`valheim/start_headless_server.sh`](valheim/start_headless_server.sh)<br>[`docker/docker-compose.valheim.yml`](docker/docker-compose.valheim.yml) | [Valheim Script & World Modifiers](https://servercfghub.com/tools/valheim-server-script-generator) | [Allow Metals Through Portals & Modifiers](https://servercfghub.com/guides/valheim-dedicated-server-world-modifiers-portals-loot) |
| **Project Zomboid** | [`project-zomboid/servertest.ini`](project-zomboid/servertest.ini)<br>[`docker/docker-compose.zomboid.yml`](docker/docker-compose.zomboid.yml) | [Zomboid `servertest.ini` & Workshop Pairing](https://servercfghub.com/tools/project-zomboid-server-config-generator) | [Fix Workshop Mods Not Loading](https://servercfghub.com/guides/project-zomboid-mods-not-loading-workshopitems-vs-mods) |
| **Enshrouded** | [`enshrouded/enshrouded_server.json`](enshrouded/enshrouded_server.json) | [Enshrouded JSON Builder & Validator](https://servercfghub.com/tools/enshrouded-server-config-generator) | [Fix Server Missing / UDP 15637](https://servercfghub.com/guides/enshrouded-server-not-showing-up-udp-15637) |
| **Palworld** | [`palworld/PalWorldSettings.ini`](palworld/PalWorldSettings.ini)<br>[`docker/docker-compose.palworld.yml`](docker/docker-compose.palworld.yml) | [PalWorldSettings.ini Generator](https://servercfghub.com/tools/palworld-config-generator) | [PalWorldSettings.ini Explained](https://servercfghub.com/guides/palworld-dedicated-server-settings-ini-explained) |
| **Minecraft** | [`minecraft/server.properties`](minecraft/server.properties)<br>[`minecraft/start-aikar.sh`](minecraft/start-aikar.sh)<br>[`minecraft/start-genzgc.sh`](minecraft/start-genzgc.sh)<br>[`minecraft/user_jvm_args.txt`](minecraft/user_jvm_args.txt)<br>[`docker/docker-compose.minecraft.yml`](docker/docker-compose.minecraft.yml) | [`server.properties` Editor](https://servercfghub.com/tools/minecraft-server-properties-generator)<br>[RAM & JVM Flags Generator](https://servercfghub.com/tools/minecraft-ram-jvm-generator) | [View vs Simulation Distance](https://servercfghub.com/guides/minecraft-view-distance-vs-simulation-distance-tps)<br>[GenZGC vs Aikar G1GC](https://servercfghub.com/guides/minecraft-java-21-generational-zgc-vs-aikars-g1gc) |
| **Docker & UFW** | [`docker/`](docker/) | [Docker Compose & UFW Generator](https://servercfghub.com/tools/docker-compose-firewall-generator) | [Docker Bypasses UFW: Protect RCON](https://servercfghub.com/guides/docker-bypasses-ufw-game-server-rcon-security) |
| **Linux Ops** | [`linux/gameserver.service`](linux/gameserver.service)<br>[`linux/backup-world.sh`](linux/backup-world.sh) | — | [systemd Auto-Restart & Backups](https://servercfghub.com/guides/linux-systemd-auto-restart-backup-script-game-servers) |

---

## Default Ports, Steam App IDs & RAM Quick Reference

| Game Server | Steam App ID | Public Game Ports | Admin / RCON (Keep Private) | Typical RAM |
| :--- | :--- | :--- | :--- | :--- |
| **Windrose** | `4129620` | `7777/udp` (direct) or invite relay | Invite code / password | 8–16 GB (≤4 players rec.) |
| **Minecraft (Java)** | — | `25565/tcp` | `127.0.0.1:25575/tcp` | 4–12 GB |
| **Palworld** | `2394010` | `8211/udp`, `27015/udp` | `127.0.0.1:25575/tcp` | 16–32 GB |
| **Enshrouded** | `2278520` | `15637/udp` | In-game `userGroups` password | 8–16 GB |
| **Valheim** | `896660` | `2456-2458/udp` | `adminlist.txt` (SteamID64) | 4–8 GB |
| **Project Zomboid** | `380870` | `16261/udp`, `16262/udp` | `127.0.0.1:27015/tcp` | 6–12 GB |
| **Rust** | `258550` | `28015/tcp+udp`, `28082/tcp` | `127.0.0.1:28016/tcp` | 10–16 GB |

---

## Quick Usage

### 1. Docker Compose v2

```bash
cp docker/docker-compose.minecraft.yml docker-compose.yml
# Change RCON_PASSWORD and MOTD, then start:
docker compose up -d
docker compose logs -f
```

### 2. Access Loopback-Bound RCON Safely Over SSH

```bash
ssh -N -L 25575:127.0.0.1:25575 user@your-vps-ip
# Then connect your local RCON client to 127.0.0.1:25575
```

### 3. Linux `systemd` + Cron World Backups

```bash
sudo cp linux/gameserver.service /etc/systemd/system/gameserver.service
sudo systemctl daemon-reload
sudo systemctl enable --now gameserver

chmod +x linux/backup-world.sh
# Crontab example (every 6 hours, 7-day retention):
# 0 */6 * * * /opt/gameserver/backup-world.sh /opt/gameserver/world /opt/backups/gameserver 7
```

## License

MIT — copy, modify, and self-host freely. PRs for new games or updated patch parameters are welcome.
