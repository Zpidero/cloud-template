FROM ghcr.io/astral-sh/uv:python3.14-alpine
COPY . .
RUN uv sync
CMD ["uv", "run", "fastapi", "run"]