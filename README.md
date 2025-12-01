# MarchCat-DC

MarchCat project for Docker Compose: MarchCat, MarchCat Storage, Postgres, PgAdmin.

IMPORTANT: building performs with cached Maven dependencies, thus Docker BuildKit option is required.

I use /etc/docker/daemon.json :
{
  "features": {
    "buildkit": true
  }
}