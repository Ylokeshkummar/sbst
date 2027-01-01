# Run with Docker Compose

This setup runs the packaged Spring Boot application in Docker and connects it to the external Clever Cloud MySQL database. Docker Compose does not start a database container.

1. Copy `.env.example` to `.env` and set `MYSQL_PASSWORD` to the database password from Clever Cloud. `.env` is ignored by Git and excluded from the Docker build context; never commit it.
2. Build and start the services:

   ```sh
   docker compose up --build -d
   ```

3. Open <http://localhost:8081>. Follow startup output with `docker compose logs -f app`.

The JDBC connection requires TLS. The application uses `DDL_AUTO=update` to create or update its schema in the configured database. Application logs and application data are stored in named volumes and survive container recreation.

Stop the app with `docker compose down`; this does not affect the external database. `docker compose down -v` removes only the local application volumes.

The database host, port, name, username, and password are configured through `.env`. Do not commit `.env` or paste the password into source files.

## Deploy with Render

`render.yaml` describes the web service; it does not provision a database. The app connects directly to the external Clever Cloud MySQL database over TLS. Blueprint configuration supplies the JDBC URL, username, and schema-update setting. Set `SPRING_DATASOURCE_PASSWORD` in the Render Dashboard when prompted; do not commit it to the Blueprint.

Back up the external database regularly with `mysqldump` or Clever Cloud's supported backup tooling, keep backups outside the database service, and periodically test a restore.
