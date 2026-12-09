"""The settings of ledger, read from environment variables."""

import os

# Where the data is: SQLite by default, PostgreSQL in Docker Compose.
DATABASE_URL = os.environ.get("DATABASE_URL", "sqlite:///ledger.db")

# The origins of the web pages that may call the API from a browser.
CORS_ORIGINS = os.environ.get(
    "CORS_ORIGINS", "http://localhost:5500,http://127.0.0.1:5500"
).split(",")
