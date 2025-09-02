# ETL + NLP Platform

**ETL Service API** + **Triton OPUS‑MT translation** + **Language Detection**  
Orchestrated by **Celery** (RabbitMQ broker, PostgreSQL result backend), with schema managed via **SQLModel/SQLAlchemy + Alembic**.  
Built with modern CI/CD, unit/integration tests, typing, **Ruff** (format/lint/import-sort), and **Pylint** as a secondary checker.

> Celery is configured to use **JSON-only** serialization for tasks & results. **No binary data** is stored in Postgres.

## Quickstart (Docker Compose)
```bash
cp .env.example .env
make up        # starts postgres, rabbitmq, api, worker
make initdb    # apply alembic migrations
# Open http://localhost:8000/docs for FastAPI docs
```

## Services
- **API**: `src/etl_platform/api/main.py` (FastAPI)
- **Celery worker**: `src/etl_platform/celery_app.py` + tasks in `src/etl_platform/tasks/`
- **DB Models**: `src/etl_platform/models.py` (SQLModel)
- **NLP**: language detection & Triton/OPUS‑MT client in `src/etl_platform/services/`

## Commands
```bash
make fmt       # ruff format
make lint      # ruff + pylint + mypy
make test      # pytest
make migrate m="create table"   # generate migration
make upgrade                    # apply migration
make downgrade                  # revert migration
```
