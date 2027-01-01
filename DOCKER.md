# Run with Docker Compose

This setup runs the packaged Spring Boot application and a persistent MySQL 8 database. On first startup, the application creates or updates its schema in the configured database. The database starts without preloaded application records.

1. Copy `.env.example` to `.env` and replace both password values with strong passwords.
2. Build and start the services:

   ```sh
   docker compose up --build -d
   ```

3. Open <http://localhost:8081>. Follow startup output with `docker compose logs -f app`.

The application waits until MySQL is healthy before starting. MySQL data, application logs, and application data are stored in named volumes and survive container recreation. The database starts without preloaded application records.

Stop the services with `docker compose down`; this keeps the data. `docker compose down -v` removes the volumes and permanently deletes the database and persisted application files.

The database name and application credentials can be changed in `.env`. Do not commit `.env`.

## Deploy with Render

`render.yaml` describes one free web service with no database. The app starts, but data features fail until a MySQL database is connected. To connect one, set `SPRING_DATASOURCE_URL`, `SPRING_DATASOURCE_USERNAME`, `SPRING_DATASOURCE_PASSWORD` and `DDL_AUTO=update` on the service.
