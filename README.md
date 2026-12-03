# Fictional University - Cloud Computing Project

Flask + PostgreSQL app, deployed with Docker Compose and on Render.

## Run with Docker
docker compose up -d --build
Open http://<VM-IP>:5000

## Environment variables
DATABASE_URL, SECRET_KEY, ADMIN_USERNAME, ADMIN_PASSWORD

## Database
db/init.sql creates the tables and sample data on the first start.
Data is kept in the named volume pgdata.