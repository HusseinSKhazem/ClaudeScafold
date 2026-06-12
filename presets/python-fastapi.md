## Stack
- Backend: Python 3.12 + FastAPI + Pydantic v2
- Tests: pytest
- Data: PostgreSQL (SQLAlchemy 2 async) / Redis

## Commands
```bash
uv sync                  # install deps
uv run pytest            # ALWAYS run before claiming done
uv run ruff check .      # lint
uv run ruff format .     # format
uv run uvicorn app.main:app --reload
```

## Conventions
- Type hints mandatory; `mypy --strict` must pass on new code.
- Pydantic models for all request/response shapes; no raw dicts across boundaries.
- One router per resource in `app/routers/`.
