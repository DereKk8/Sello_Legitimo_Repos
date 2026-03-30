# Guía de Incorporación del Desarrollador — Infraestructura Compartida

## Propósito de este repositorio

Este repositorio **no contiene lógica de aplicación**. Su único propósito es definir y mantener el entorno de desarrollo compartido (Docker Compose) que todos los demás subsistemas de Sello Legítimo utilizan como dependencia de infraestructura.

## Stack del subsistema

- **Orquestación local:** Docker Compose como pieza central para levantar y coordinar contenedores de desarrollo.
- **Servicios de datos:** PostgreSQL para persistencia relacional y Redis para caché/sesiones compartidas.
- **Integración asíncrona:** RabbitMQ como bus AMQP para comunicación entre servicios.
- **Herramientas operativas:** Adminer para inspección de datos y contenedor de desarrollo (workspace-dev) para estandarizar herramientas de los equipos.
- **Rol de .NET:** El contenedor `workspace-dev` incluye SDK de .NET para soporte de tooling y posibles componentes auxiliares; no forma parte del stack base de los servicios actuales.

---

## ¿Qué se puede modificar aquí?

| Elemento | ¿Modificable? | Notas |
|---|---|---|
| `docker-compose.yml` | ✅ Sí | Solo versiones de imagen, puertos, healthchecks |
| `.env.ejemplo` | ✅ Sí | Al agregar nuevas variables de entorno |
| `docs/` | ✅ Sí | Mantener documentación actualizada |
| `src/` | ⛔ No | Reservado como placeholder estructural |

---

## Flujo de trabajo esperado

1. Hacer fork o clonar el repositorio
2. Crear una rama descriptiva: `mejora/actualizar-version-postgres`
3. Aplicar el cambio mínimo necesario
4. Verificar que `docker compose up -d` funciona correctamente tras el cambio
5. Abrir un Pull Request con descripción del cambio y su impacto en los demás subsistemas

---

## Convenciones

- **Nombres de servicios:** en español, en minúsculas con guiones (`sello-postgres`, `sello-redis`)
- **Nombres de volúmenes:** descriptivos y en español (`datos-postgres`, `datos-redis`)
- **Variables de entorno:** en mayúsculas con guiones bajos, prefijo descriptivo (`POSTGRES_USUARIO`, `REDIS_CONTRASENA`)
- **Comentarios en archivos:** siempre en español

---

## Impacto de cambios

Cualquier modificación en este repositorio puede afectar **todos los demás subsistemas**. Antes de hacer cambios:

1. Notificar al equipo mediante un issue en este repositorio
2. Verificar compatibilidad con los `devcontainer.json` de los otros repos
3. Actualizar la documentación correspondiente en `/docs`
