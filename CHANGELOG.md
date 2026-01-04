# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- README.md with comprehensive documentation
- .gitignore to exclude local data and temporary files
- .dockerignore for smaller build contexts
- .env.example with all configurable environment variables
- Docker healthcheck for server health monitoring
- Resource limits (CPU and memory) in docker-compose.yml
- Container labels for identification and orchestration
- Multi-stage Dockerfile with non-root user
- Makefile with common tasks (start, stop, backup, update, monitor, etc.)
- Admin utility scripts in scripts/ directory:
  - console.sh - Send commands to server
  - backup.sh - Backup data directory
  - restore.sh - Restore from backup
  - update.sh - Update to new server version
  - monitor.sh - Monitor server health and resources
  - install-map.sh - Install custom maps
  - rotate-logs.sh - Rotate old log files
- Config presets directory with example content patches
- Systemd service file for auto-start on boot
- Content patch examples for different game modes
- Pre-commit hooks for docker-compose validation
- Smoke test script for validation
- Version update automation script

### Changed
- Updated Dockerfile to use Alpine Linux for smaller image size
- Container now runs as non-root user (mindustry:1000)
- Docker compose configuration supports environment variables
- LAN IP configuration moved to .env file
- Healthchecks auto-restart unhealthy containers

### Security
- Container runs as non-root user (UID 1000)
- Multi-stage build reduces attack surface
- Healthchecks detect and auto-restart failed servers
- Resource limits prevent resource exhaustion

### Documentation
- Added comprehensive README.md
- Added AGENTS.md with operational procedures
- Added CHANGELOG.md for tracking changes
- Added inline documentation for all scripts
