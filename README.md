# smd-app

Personal finance ledger for the command line: balances, spending and monthly reports using a SQLite database.

## Run it

Import transactions from the CSV file:

```
uv run ledger import
```

View the reports:

```
uv run ledger balance
uv run ledger spending
uv run ledger months
```

Add a transaction:

```
uv run ledger add checking -12.50 restaurants "Lunch with a client" --date 2026-03-31
```

## Roadmap

- Monthly report of income and spending (completed)
- A database instead of a CSV file (completed)
- A web API and a dashboard

## Author

paumartin1

## Run with Docker Compose

Copy the environment configuration:

```bash
cp .env.example .env
```

Choose your own alphanumeric PostgreSQL password in `.env`.
Never commit this file.

Build and start the application:

```bash
docker compose up --build
```

Services:

- Frontend: http://localhost:8080
- API: http://localhost:8000
- API documentation: http://localhost:8000/docs
- PostgreSQL: port 5432

To import the CSV into an empty PostgreSQL database, run the
following command from the repository with uv installed:

```bash
(
  read -rsp "PostgreSQL password: " password
  echo
  DATABASE_URL="postgresql+psycopg://ledger:${password}@localhost:5432/ledger" uv run ledger import
)
```

Use the password configured in `.env`.

Check the balances inside the API container:

```bash
docker compose exec api ledger balance
```

Stop the application:

```bash
docker compose down
```

The named volume `pgdata` preserves the database between restarts.
Using `docker compose down -v` deletes the volume and its data.

On Linux, Docker commands may require sudo. The frontend bind
mount includes the SELinux label option for compatibility with Fedora.
