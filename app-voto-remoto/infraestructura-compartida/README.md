# Infraestructura Compartida — Plantilla Base

Repositorio de configuracion del entorno de desarrollo compartido.

## Descripcion general

Este repositorio se mantiene como base neutra para iniciar desarrollo. No debe contener logica de negocio, implementaciones de dominio ni datos funcionales.

## Servicios provistos

| Servicio | Puerto | Descripción |
|---|---|---|
| PostgreSQL | `5432` | Base de datos relacional principal |
| Redis | `6379` | Caché y gestión de sesiones |
| RabbitMQ | `5672` / `15672` | Bus de mensajes AMQP + UI de administración |
| Adminer | `8080` | Explorador visual de base de datos |
| workspace-dev | N/A | Contenedor de desarrollo para Dev Containers (Java, Node, .NET y utilidades CLI) |

## Inicio rapido

```bash
cp .env.ejemplo .env
docker compose up -d
```

Al abrir cualquier repositorio del ecosistema en Dev Container, se ejecuta `.devcontainer/post-create.sh` para dejar listo el entorno de trabajo (herramientas CLI y bootstrap de dependencias) sin instalación manual en el host.

Los scripts SQL incluidos en `scripts/` se mantienen como placeholders sin DDL ni datos de dominio.

## Documentación

| Documento | Descripción |
|---|---|
| [Guía de entorno de desarrollo](docs/guia-entorno-desarrollo.md) | Cómo levantar y verificar los servicios |
| [Guía de incorporación](docs/guia-incorporacion-desarrollador.md) | Cómo contribuir a este repositorio |
| [Estructura del proyecto](docs/estructura-proyecto.md) | Organización de carpetas y responsabilidades |
