# smd-app

Personal finance ledger for the command line: balances, spending and monthly reports from a CSV file.

## Run it

    uv run ledger balance
    uv run ledger spending

## Run with Docker

Copy `.env.example` to `.env` and choose your own password in it (`.env` is never committed):

    cp .env.example .env

Start the API, PostgreSQL and the web page:

    docker compose up --build

- The page: http://localhost:8080
- The API: http://localhost:8000/api

Load the CSV file into PostgreSQL from your laptop, with the password of `.env`
instead of `<password>`:

    DATABASE_URL=postgresql://ledger:<password>@localhost:5432/ledger uv run ledger import

Stop it with `docker compose down`. The data stays in the volume `pgdata`
(`docker compose down -v` deletes it).

## Roadmap

- Monthly report of income and spending
- A database instead of a CSV file
- A web API and a dashboard

## Author
ferreirasara-cpu
