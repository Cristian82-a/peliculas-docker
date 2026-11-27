# Películas: aplicación Node.js + MongoDB con Docker

Aplicación web (Express + Nunjucks) que hace un CRUD de películas sobre MongoDB.
Las imágenes están publicadas en GitHub Container Registry:

- `ghcr.io/cristian82-a/peliculas-app:1.0`: la aplicación
- `ghcr.io/cristian82-a/peliculas-mongo:1.0`: MongoDB 7.0 con las películas iniciales

## Requisitos

Solo Docker (con Docker Compose). No hace falta instalar Node.js ni MongoDB.

## Puesta en marcha

```bash
git clone https://github.com/Cristian82-a/peliculas-docker.git
cd peliculas-docker
cp .env.example .env        # y edita .env para poner tu propia contraseña
docker compose pull         # descarga las imágenes desde ghcr.io
docker compose up -d        # arranca MongoDB y la aplicación
```

Abre http://localhost:3000/web/movies

## Parar

```bash
docker compose down         # para y borra los contenedores (los datos se conservan)
docker compose down -v      # además BORRA los datos (vuelven los iniciales)
```

