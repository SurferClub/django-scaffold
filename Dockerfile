FROM python:3.12-slim as build
COPY --from=ghcr.io/astral-sh/uv /uv /uvx /bin/

LABEL com.haram.www="0.0.1-beta"

WORKDIR /app
COPY . .

RUN --mount=type=bind,source=pyproject.toml,target=pyproject.toml\
    uv lock\
    uv sync --frozen

<<<<<<< HEAD
=======
EXPOSE 8000


>>>>>>> d76d7fc (docker labels)
ENTRYPOINT [ "uv" , "run" ,"manage.py" , "runserver" ]
