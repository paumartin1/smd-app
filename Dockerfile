
# The image of the API: Python 3.14 and uv, the locked dependencies, the code of ledger.
FROM ghcr.io/astral-sh/uv:0.12.9-python3.14-trixie-slim

WORKDIR /app

# Copy packages from uv's cache, compile the code and print logs immediately.
ENV UV_LINK_MODE=copy \
    UV_COMPILE_BYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install dependencies before copying the project code.
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

# Then the code, which changes more often.
COPY README.md ./
COPY src/ src/
RUN uv sync --frozen --no-dev

# Use the programs of the virtual environment without uv run.
ENV PATH="/app/.venv/bin:$PATH"

# Run as a user without privileges, not as root.
RUN useradd --system --no-create-home ledger
USER ledger

EXPOSE 8000
CMD ["fastapi", "run", "src/ledger/api.py", "--port", "8000"]
