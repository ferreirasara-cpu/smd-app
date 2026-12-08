# The image of the API: Python 3.14 and uv, the locked dependencies, the code of ledger.
FROM ghcr.io/astral-sh/uv:0.12.9-python3.14-trixie-slim

WORKDIR /app

# Copy the packages from uv's cache instead of linking them, compile the code once,
# and print the logs as soon as they are written.
ENV UV_LINK_MODE=copy \
    UV_COMPILE_BYTECODE=1 \
    PYTHONUNBUFFERED=1

# The dependencies first, in a layer of their own, which is rebuilt only
# when they change: copy pyproject.toml and uv.lock, and install the
# locked dependencies, without the development ones and without the project.
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

# Then the code, which changes more often.
COPY README.md ./
COPY src/ src/
RUN uv sync --frozen --no-dev

# The programs of the virtual environment (fastapi, ledger) without `uv run`.
ENV PATH="/app/.venv/bin:$PATH"

# Run as a user without privileges, not as root.
RUN useradd --system --no-create-home ledger
USER ledger

EXPOSE 8000
CMD ["fastapi", "run", "src/ledger/api.py", "--port", "8000"]
