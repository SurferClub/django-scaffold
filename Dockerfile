FROM python:3.12-slim as build
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

LABEL com.haram.www="0.0.1-beta"

WORKDIR /app
COPY . .

RUN --mount=type=bind,source=pyproject.toml,target=pyproject.toml\
    --mount=type=cache,target=/root/.cache/uv \
    --mount=type=bind,source=uv.lock,target=uv.lock\
    uv sync --frozen

RUN uv run manage.py makemigrations && \
    uv run manage.py migrate

ENTRYPOINT [ "uv" , "run" ,"manage.py" , "runserver", "8000" ]
