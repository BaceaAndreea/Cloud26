# Docker Compose Lab — Bug Fix Log

| # | Bug Description | Command Used | Fix |
|--|----------------|-------------|-----|
| 1 | API container failed with "Unable to access jarfile application.jar" | docker compose up --build / docker compose logs api | Fixed mismatch between copied jar (app.jar) and executed jar (application.jar) by updating CMD to use app.jar |
| 2 | Database data not persistent | docker compose down | Added Docker volume for PostgreSQL data |
| 3 | Hardcoded database password | inspected docker-compose.yml | Moved password to .env file |
| 4 | API starts before database | docker compose logs api | Added depends_on db |
| 5 | Missing healthcheck for API | assignment requirement | Added healthcheck configuration to api service |
| 6 | Missing watcher service | assignment requirement | Implemented watcher with multi-stage Dockerfile and API ping |
