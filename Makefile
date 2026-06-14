.PHONY: up down restart status logs clean help

# Default target
help:
	@echo ""
	@echo "  Vigil — Open-source observability stack"
	@echo ""
	@echo "  Commands:"
	@echo "    make up         Start all services"
	@echo "    make down       Stop all services"
	@echo "    make restart    Restart all services"
	@echo "    make status     Show running containers"
	@echo "    make logs       Tail logs (all services)"
	@echo "    make clean      Stop and remove all data volumes"
	@echo "    make open       Open Grafana in browser"
	@echo ""

up:
	@cp -n .env.example .env 2>/dev/null || true
	docker compose up -d
	@echo ""
	@echo "  ✓ Vigil is running"
	@echo ""
	@echo "    Grafana    →  http://localhost:3000  (admin / vigil)"
	@echo "    Prometheus →  http://localhost:9090"
	@echo "    Jaeger     →  http://localhost:16686"
	@echo "    Alertmanager → http://localhost:9093"
	@echo ""

down:
	docker compose down

restart:
	docker compose restart

status:
	docker compose ps

logs:
	docker compose logs -f

logs-%:
	docker compose logs -f $*

clean:
	docker compose down -v
	@echo "All containers and volumes removed."

open:
	@open http://localhost:3000 || xdg-open http://localhost:3000

reload-prometheus:
	curl -X POST http://localhost:9090/-/reload

reload-alertmanager:
	curl -X POST http://localhost:9093/-/reload
