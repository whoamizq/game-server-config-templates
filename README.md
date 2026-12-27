# Game Server Config Templates (Docker, INI, JSON & Startup Scripts)

Clean, syntax-checked starter configurations and Docker Compose v2 stacks for self-hosting dedicated survival & sandbox game servers on Linux or Windows.

Every template here avoids the most common self-hosting traps:
- **RCON / admin ports bound to `127.0.0.1`** in Docker stacks (because Docker bypasses UFW via `iptables`).
- **Valid single-line INI / strict JSON** without trailing commas or broken quotes.
- **No `set -e` bugs** in Linux auto-restart loops.

---

## Included Templates & Free Browser Editors

Prefer tweaking sliders or importing your existing file in the browser? Every template below pairs with a free, no-login, 100% client-side generator on **[ServerCfg](https://servercfghub.com/tools)**:

| Game | Repo Template | Free Visual Generator | Troubleshooting Guide |
| :--- | :--- | :--- | :--- |
| **Palworld** | [`palworld/PalWorldSettings.ini`](palworld/PalWorldSettings.ini) | [PalWorldSettings.ini Generator & Validator](https://servercfghub.com/tools/palworld-config-generator) | [PalWorldSettings.ini Explained](https://servercfghub.com/guides/palworld-dedicated-server-settings-ini-explained) |
| **Enshrouded** | [`enshrouded/enshrouded_server.json`](enshrouded/enshrouded_server.json) | [Enshrouded JSON Builder & Validator](https://servercfghub.com/tools/enshrouded-server-config-generator) | [Fix Server Missing / UDP 15637](https://servercfghub.com/guides/enshrouded-server-not-showing-up-udp-15637) |
| **Project Zomboid** | [`project-zomboid/servertest.ini`](project-zomboid/servertest.ini) | [Zomboid `servertest.ini` & Workshop Mods Pairing](https://servercfghub.com/tools/project-zomboid-server-config-generator) | [Fix Workshop Mods Not Loading](https://servercfghub.com/guides/project-zomboid-mods-not-loading-workshopitems-vs-mods) |
| **Minecraft** | [`minecraft/server.properties`](minecraft/server.properties) & [`start-aikar.sh`](minecraft/start-aikar.sh) | [Minecraft `server.properties` Editor](https://servercfghub.com/tools/minecraft-server-properties-generator) · [RAM & JVM Flags](https://servercfghub.com/tools/minecraft-ram-jvm-generator) | [View vs Simulation Distance](https://servercfghub.com/guides/minecraft-view-distance-vs-simulation-distance-tps) · [GenZGC vs Aikar G1GC](https://servercfghub.com/guides/minecraft-java-21-generational-zgc-vs-aikars-g1gc) |
| **Valheim** | [`valheim/start_headless_server.sh`](valheim/start_headless_server.sh) | [Valheim Startup Script & World Modifiers](https://servercfghub.com/tools/valheim-server-script-generator) | [Allow Metals Through Portals & World Modifiers](https://servercfghub.com/guides/valheim-dedicated-server-world-modifiers-portals-loot) |
| **Docker & UFW** | [`docker/`](docker/) | [Multi-Game Docker Compose & UFW Generator](https://servercfghub.com/tools/docker-compose-firewall-generator) | [Docker Bypasses UFW: Keep RCON Private](https://servercfghub.com/guides/docker-bypasses-ufw-game-server-rcon-security) |

---

## Default Port Quick Reference

| Game Server | Public Game Ports | Admin / RCON Port (Keep Private) | Typical RAM |
| :--- | :--- | :--- | :--- |
| **Minecraft (Java)** | `25565/tcp` | `127.0.0.1:25575/tcp` | 4–12 GB |
| **Palworld** | `8211/udp`, `27015/udp` | `127.0.0.1:25575/tcp` | 16–32 GB |
| **Enshrouded** | `15637/udp` | In-game `userGroups` password | 8–16 GB |
| **Valheim** | `2456-2458/udp` | `adminlist.txt` (SteamID64) | 4–8 GB |
| **Project Zomboid** | `16261/udp`, `16262/udp` | `127.0.0.1:27015/tcp` | 6–12 GB |
| **Rust** | `28015/tcp+udp`, `28082/tcp` | `127.0.0.1:28016/tcp` | 10–16 GB |

> **Security note:** On Linux hosts running Docker, published ports bypass UFW via `iptables PREROUTING`. Always bind RCON/admin ports to `127.0.0.1` and connect over an SSH tunnel (`ssh -N -L 25575:127.0.0.1:25575 user@your-vps`).

---

## Quick Usage (Docker Compose v2)

```bash
# Example: launch a Paper Minecraft server with Aikar flags & private RCON
cp docker/docker-compose.minecraft.yml docker-compose.yml
# Edit RCON_PASSWORD and MOTD, then start:
docker compose up -d
docker compose logs -f
```

## License

MIT — copy, modify, and self-host freely. PRs for additional games or updated patch parameters are welcome!
