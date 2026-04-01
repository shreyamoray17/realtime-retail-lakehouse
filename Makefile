SHELL := /bin/bash

PROJECT_NAME := realtime-retail-lakehouse
COMPOSE := docker compose

.PHONY: up down ps logs build clean

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down -v

ps:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs -f --tail=200

build:
	$(COMPOSE) build --no-cache

clean:
	$(COMPOSE) down -v --remove-orphans
	rm -rf .venv || true
	rm -rf .pytest_cache || true
	rm -rf spark-warehouse || true

