# Repository Guidelines

## Project Structure
This repo runs a LAN-only Mindustry dedicated server with Docker Compose.
- `docker-compose.yml` (repo root) is the service definition.
- `Dockerfile` (repo root) pins the Mindustry server jar version.
- `.env` (repo root, copy from .env.example) configures LAN IP, server settings, and resource limits.
- `Makefile` (repo root) provides common tasks (start, stop, backup, update, monitor, etc.).
- `scripts/` directory contains admin utilities (backup, restore, update, monitor, etc.).
- `systemd/` directory contains optional systemd service file for auto-start on boot.
- `config/presets/` directory contains example content patch configurations.
- Host data lives under `/opt/mindustry/`:
  - `/opt/mindustry/data/` (persistent server data)
  - `/opt/mindustry/data/config/` (maps, mods, logs, settings)
  - `/opt/mindustry/data/config/patches/` (content patch files)

## Build, Run, and Dev Commands
Run from the repo root:
- `make start` build and start server.
- `make stop` stop server.
- `make restart` restart server.
- `make status` check container status.
- `make logs` view server logs.
- `sudo ss -lntup | rg 6567` confirm LAN-only bind.
- `make test` run smoke tests.
- `make lint` validate docker-compose configuration.

Admin console helpers (send to server stdin):
- List maps: `sudo docker exec mindustry sh -c 'printf "maps\n" > /proc/1/fd/0'`
- Host map: `sudo docker exec mindustry sh -c 'printf "host <map>\n" > /proc/1/fd/0'`
- End game: `sudo docker exec mindustry sh -c 'printf "gameover\n" > /proc/1/fd/0'`

## Version Pinning
Clients must match the server build. Update `Dockerfile` to the exact server jar:
`https://github.com/Anuken/Mindustry/releases/download/v<version>/server-release.jar`

## Maps and Game Options
- Add custom maps to `/opt/mindustry/data/config/maps/` (`*.msav`).
- Use the console `maps` and `host <map>` commands to switch.
- Use `config` and `config <key> <value>` for server options.

## Coding Style
- YAML indentation: 2 spaces.
- Keep filenames lowercase with dashes.
- Add only short, helpful comments.
- Scripts must be executable (`chmod +x scripts/*.sh`).
- Environment variables for configuration in .env file.

## Testing/Validation
No automated tests. Validate by:
- Docker + Compose versions: `docker version`, `docker compose version`.
- Listening only on LAN IP for TCP+UDP 6567.
- Client can join on same Wi-Fi.

## Commit & PR Guidelines
Use Conventional Commits (e.g., `feat: pin v154.3 server jar`). PRs should list commands run and join instructions.

## Security (LAN-Only)
- Bind published ports to the primary LAN IPv4, never `0.0.0.0`.
- Enforce LAN-only firewall rules if requested.
- No WAN or Tailscale exposure.

## Operations Runbook
1) Install Docker Engine + Compose plugin.
2) Detect default-route interface and LAN IPv4/CIDR.
3) Copy `.env.example` to `.env` and set LAN_IP.
4) Create `/opt/mindustry/data/`.
5) Set LAN-only port bindings in `docker-compose.yml` (or via .env).
6) Pin server jar in `Dockerfile` to client build.
7) Ensure auto-hosting with `command: ["host"]`.
8) Start with `make start`.
9) Provide join instructions: `Mindustry -> Play -> Join -> Add Server -> <LAN_IP>:6567`.

## Makefile Tasks
Common operations:
- `make help` - Show all available tasks
- `make start` - Start server
- `make stop` - Stop server
- `make restart` - Restart server
- `make logs` - View server logs
- `make status` - Check container status
- `make backup` - Backup data directory
- `make restore` - Restore from backup (specify BACKUP=filename)
- `make update` - Update to new version (specify VERSION=vX.Y.Z)
- `make monitor` - Run health check and monitoring
- `make console CMD="<command>"` - Send command to server console
- `make install-map MAP=<path>` - Install a map file
- `make test` - Run smoke tests
- `make clean` - Stop and remove container

## Scripts
Admin utilities in `scripts/` directory:
- `console.sh` - Send commands to server console
- `backup.sh` - Backup data directory
- `restore.sh` - Restore from backup
- `update.sh` - Update to new server version
- `monitor.sh` - Monitor server health and resources
- `install-map.sh` - Install custom maps
- `rotate-logs.sh` - Rotate old log files
- `test.sh` - Run smoke tests

## Security Improvements
- Multi-stage Dockerfile with Alpine Linux for smaller image size
- Container runs as non-root user (UID 1000)
- Healthchecks detect and auto-restart unhealthy containers
- Resource limits prevent CPU/memory exhaustion
- Ports bound only to configured LAN IPv4 (never 0.0.0.0)
- Environment variable configuration avoids hardcoded values

## Agent Instructions
Keep this file updated as structure changes. If unsure, run `/init` to regenerate a draft and then tailor to this repo.
