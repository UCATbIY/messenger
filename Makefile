.PHONY: help build up down restart logs clean dev

ifneq (,$(wildcard .env.dev))
  include .env.dev
  export
endif

help:
	@echo ""
	@echo "available commands:"
	@echo "-------------------"
	@echo "make build"
	@echo "make up"
	@echo "make down"
	@echo "make restart"
	@echo "make logs"
	@echo "make clean"
	@echo "make dev"
	@echo ""

build:
	docker-compose build

up:
	docker-compose up -d
	@echo "client: http://localhost:${CLIENT_PORT}"
	@echo "server: http://localhost:${SERVER_PORT}"
	@echo "database: http://localhost${DB_PORT}"
down:
	docker-compose down

restart: down up

logs:
	docker-compose logs -f

clean: down
	docker-compose down -v
	docker system prune -f
	@echo "clean finished"

dev: build up logs