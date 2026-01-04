# Mindustry Dedicated Server (Docker)

LAN-only Mindustry dedicated server running in Docker Compose with auto-hosting.

## Prerequisites

- Docker Engine 20.10+
- Docker Compose plugin
- Linux host with primary network interface

## Quick Start

1. Configure your LAN IP in `.env`:
   ```bash
   cp .env.example .env
   # Edit .env and set LAN_IP to your primary IPv4
   ```

2. Create data directory:
   ```bash
   sudo mkdir -p /opt/mindustry/data
   sudo chown -R $USER:$USER /opt/mindustry/data
   ```

3. Build and start:
   ```bash
   sudo docker compose up -d --build
   ```

4. Verify LAN-only bind:
   ```bash
   sudo ss -lntup | rg 6567
   ```

5. Join the server:
   - Open Mindustry client
   - Play -> Join -> Add Server -> `<LAN_IP>:6567`

## Environment Variables

Configure via `.env` file:

| Variable | Default | Description |
|----------|---------|-------------|
| `LAN_IP` | `192.168.1.100` | Primary LAN IPv4 address |
| `SERVER_NAME` | `Mindustry Server` | Server display name |
| `MAX_PLAYERS` | `32` | Maximum concurrent players |
| `SERVER_PASSWORD` | `` | Optional server password |
| `MAP_NAME` | `Ancient Caldera` | Default map to host |
| `AUTO_RESTART` | `true` | Auto-restart on crash |

## Admin Commands

Send commands to server console via stdin:

```bash
# List available maps
sudo docker exec mindustry sh -c 'printf "maps\n" > /proc/1/fd/0'

# Host a specific map
sudo docker exec mindustry sh -c 'printf "host <map_name>\n" > /proc/1/fd/0'

# End current game
sudo docker exec mindustry sh -c 'printf "gameover\n" > /proc/1/fd/0'

# View server config
sudo docker exec mindustry sh -c 'printf "config\n" > /proc/1/fd/0'

# Set config value
sudo docker exec mindustry sh -c 'printf "config <key> <value>\n" > /proc/1/fd/0'
```

## Using Makefile

Common tasks:

```bash
make start          # Start server
make stop           # Stop server
make restart        # Restart server
make logs           # View logs
make status         # Check status
make backup         # Backup data directory
make restore        # Restore from backup
make update         # Update to new version
make monitor        # Run health check
make clean          # Stop and remove container
```

## Adding Custom Maps

1. Place `.msav` files in `/opt/mindustry/data/config/maps/`
2. List maps: `make console` then `maps`
3. Host map: `make console` then `host <map_name>`

## Content Patches

Use Mindustry's content patch system (v154.3+) to modify game balance:

1. Create patch files in `/opt/mindustry/data/config/patches/`
2. Patch files are `.json` following the [official format](https://mindustrygame.github.io/wiki/contentpatches/)
3. Server loads patches automatically on startup

## Backup & Restore

### Backup

```bash
make backup
# Or manually:
sudo tar -czf /opt/mindustry/backup-$(date +%Y%m%d-%H%M%S).tar.gz -C /opt/mindustry data
```

### Restore

```bash
make restore
# Or manually:
sudo tar -xzf /opt/mindustry/backup-20240104-120000.tar.gz -C /opt/mindustry
sudo docker compose restart
```

## Monitoring

Check server health:

```bash
make monitor
# Shows: container status, resource usage, disk space, recent logs
```

## Version Updates

1. Update `MINDUSTRY_VERSION` in `.env`
2. Run: `make update`

This downloads the new server jar and rebuilds the container.

## Security

- Ports bound only to configured LAN IPv4 (never `0.0.0.0`)
- Container runs as non-root user
- Healthchecks detect and auto-restart failed servers
- No WAN exposure by design

## Troubleshooting

### Server won't start

```bash
sudo docker logs --tail=200 mindustry
```

### Players can't connect

- Verify LAN IP: `ip addr show | grep inet`
- Check port bindings: `sudo ss -lntup | rg 6567`
- Confirm firewall allows TCP/UDP 6567

### High memory usage

Edit `docker-compose.yml` to adjust memory limits:
```yaml
deploy:
  resources:
    limits:
      memory: 512M
```

## Systemd Service (Optional)

For auto-start on boot, use the provided service file:

```bash
sudo cp systemd/mindustry-server.service /etc/systemd/system/
sudo systemctl enable mindustry-server
sudo systemctl start mindustry-server
```

## Development

Run smoke tests:
```bash
make test
```

Validate docker-compose syntax:
```bash
docker compose config
```

## License

This server setup uses the Mindustry server jar from [Anuken/Mindustry](https://github.com/Anuken/Mindustry), which is licensed under GPL-3.0.
