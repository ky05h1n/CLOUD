DOCKER_COMPOSE = docker-compose

.PHONY: help clean clean-containers clean-images clean-volumes nuke start stop restart

help:
	@echo "Available commands:"
	@echo "  clean          - Remove all containers and volumes"
	@echo "  nuke           - Remove everything: containers, images, volumes, networks"
	@echo "  start          - Start containers"
	@echo "  stop           - Stop containers"
	@echo "  restart        - Restart containers"
	@echo "  clean-containers - Remove all containers (running and stopped)"
	@echo "  clean-images   - Remove all images"
	@echo "  clean-volumes  - Remove all volumes"

clean-containers:
	@echo "Removing all containers..."
	docker rm -f $(shell docker ps -aq) 2>/dev/null || true


clean-images:
	@echo "Removing all images..."
	docker rmi -f $(shell docker images -aq) 2>/dev/null || true

clean-volumes:
	@echo "Removing all volumes..."
	docker volume rm $(shell docker volume ls -q) 2>/dev/null || true

clean-networks:
	@echo "Removing unused networks..."
	docker network prune -f

clean: stop clean-containers clean-volumes
	@echo "Clean completed"

nuke: stop clean-containers clean-images clean-volumes clean-networks
	@echo "Nuclear cleanup completed - all Docker resources removed"

start:
	@echo "Starting containers..."
	$(DOCKER_COMPOSE) up -d

stop:
	@echo "Stopping containers..."
	$(DOCKER_COMPOSE) down

restart: stop start
	@echo "Containers restarted"

fresh-start: nuke start
	@echo "Fresh start completed"