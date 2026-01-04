.PHONY: help start stop restart logs status backup restore update monitor clean console test lint install-map rotate-logs

CONTAINER_NAME ?= mindustry
BACKUP_DIR ?= /opt/mindustry/backups
DATA_DIR ?= /opt/mindustry/data

help: ## Show this help message
	@echo "Available targets:"
	@awk 'BEGIN {FS = ":.*##"; printf "%-20s %s\n", "Target", "Description"} /^[a-zA-Z_-]+:.*?##/ {printf "%-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

start: ## Start the server
	docker compose up -d

stop: ## Stop the server
	docker compose stop

restart: ## Restart the server
	docker compose restart

logs: ## View server logs
	docker logs --tail=100 -f $(CONTAINER_NAME)

status: ## Check container status
	docker ps --filter name=$(CONTAINER_NAME)

console: ## Send command to server console (usage: make console CMD="maps")
	@if [ -z "$(CMD)" ]; then \
		echo "Usage: make console CMD=\"<command>\""; \
		echo "Examples:"; \
		echo "  make console CMD=\"maps\""; \
		echo "  make console CMD=\"host <map_name>\""; \
		echo "  make console CMD=\"gameover\""; \
	else \
		docker exec $(CONTAINER_NAME) sh -c 'printf "$(CMD)\n" > /proc/1/fd/0'; \
	fi

backup: ## Backup data directory
	@./scripts/backup.sh

restore: ## Restore from backup (usage: make restore BACKUP=backup-20240104-120000.tar.gz)
	@./scripts/restore.sh $(BACKUP)

update: ## Update to new version (usage: make update VERSION=v154.3)
	@if [ -z "$(VERSION)" ]; then \
		echo "Usage: make update VERSION=<version>"; \
		echo "Example: make update VERSION=v154.3"; \
	else \
		./scripts/update.sh $(VERSION); \
	fi

monitor: ## Run health check and monitoring
	@./scripts/monitor.sh

clean: ## Stop and remove container
	docker compose down

test: ## Run smoke tests
	@./scripts/test.sh

lint: ## Validate docker-compose configuration
	docker compose config

install-map: ## Install a map file (usage: make install-map MAP=path/to/map.msav)
	@if [ -z "$(MAP)" ]; then \
		echo "Usage: make install-map MAP=<path_to_map.msav>"; \
	else \
		./scripts/install-map.sh $(MAP); \
	fi

rotate-logs: ## Rotate old logs
	@./scripts/rotate-logs.sh
