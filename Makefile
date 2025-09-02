.PHONY: up down logs initdb migrate upgrade downgrade fmt lint test

up:
    docker compose up -d --build

down:
    docker compose down -v

logs:
    docker compose logs -f --tail=200

initdb:
    docker compose run --rm api bash -lc "alembic upgrade head"

migrate:
    @if [ -z "$(m)" ]; then echo "Usage: make migrate m='message'"; exit 1; fi
    docker compose run --rm api bash -lc "alembic revision --autogenerate -m \"$(m)\""

upgrade:
    docker compose run --rm api bash -lc "alembic upgrade head"

downgrade:
    docker compose run --rm api bash -lc "alembic downgrade -1"

fmt:
    docker compose run --rm api bash -lc "ruff format && ruff check --fix"

lint:
    docker compose run --rm api bash -lc "ruff check && pylint src || true && mypy src"

test:
    docker compose run --rm api bash -lc "pytest -q"
