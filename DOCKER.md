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

The root `render.yaml` is a Render Blueprint for the public Docker-based app and a private MySQL 8 service. Both services are pinned to the `oregon` region so they can communicate over Render's private network. The app connects to `sbst-mysql:3306`; Render generates the MySQL app and root passwords. The app is configured to listen on Render's `PORT`, while Compose continues to expose it locally on port 8081.

1. Push this project to a Git provider supported by Render. Keep `.env` out of the repository; `.gitignore` excludes it and `.dockerignore` excludes environment files from the build context.
2. In the Render Dashboard, choose **New → Blueprint**, connect the repository, and select the branch containing `render.yaml`.
3. Review the Blueprint's service plans and persistent disks, then apply it. Render will build the app from the repository's existing `Dockerfile` and create both services. The MySQL service is private and is not reachable from the public internet.
4. Open the public web service URL after both services deploy. The app creates or updates its schema; no SQL dump or seed folder is needed for an empty database.

### Cost and backups

The Blueprint uses a `1c-2g` app plan ($25/month) and a `0.5c-512mb` MySQL plan ($7/month). Each persistent disk is 10 GB; Render lists SSD storage at $0.25/GB/month, or about $2.50/month per disk. The estimated baseline is therefore about **$37/month**, before taxes, bandwidth, or other usage ([Render pricing](https://render.com/pricing), [persistent disks](https://render.com/docs/disks)). Persistent disks require paid services and limit each service to a single instance; confirm the current total and your workspace plan before applying the Blueprint. The MySQL plan is intentionally small and may need more memory as the database grows.

Render disk snapshots are not a substitute for database backups. Schedule regular logical backups with `mysqldump`, store them somewhere outside the MySQL service/disk, and periodically test restoring one.
