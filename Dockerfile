FROM python:3.15-slim

LABEL TsungWing.Wong="TsungWing_Wong@outlook.com"

# Install uv.
COPY --from=ghcr.io/astral-sh/uv:0.14.0 /uv /uvx /bin/

# Copy the application into the container.
COPY . /app

# Install the application dependencies.
WORKDIR /app
RUN uv sync --frozen --no-cache

# RUN pip install uv \
#     && touch config.yaml \
#     && uv pip install .

EXPOSE 9580

# Run the application.
CMD ["/app/.venv/bin/fastapi", "run", "main.py", "--port", "9580"]