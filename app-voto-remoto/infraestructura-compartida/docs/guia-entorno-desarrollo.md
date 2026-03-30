# Guía de Entorno de Desarrollo — Infraestructura Compartida

## Prerrequisitos

Antes de continuar, asegúrate de tener instalados:

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (v24+) o Docker Engine en Linux
- [VS Code](https://code.visualstudio.com/) con la extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- Git

---

## Pasos para levantar el entorno

### 1. Clonar el repositorio

```bash
git clone https://github.com/At-Sovereign-Technologies/infraestructura-compartida.git
cd infraestructura-compartida
```

### 2. Configurar variables de entorno

```bash
cp .env.ejemplo .env
# Editar .env si se requieren valores diferentes a los predeterminados
```

### 3. Iniciar los servicios de infraestructura

```bash
docker compose up -d
```

Si abres este repositorio en Dev Container, la post-configuración automática (`.devcontainer/post-create.sh`) instala `pg_isready`, `redis-cli` y `dotnet-ef` para evitar dependencias manuales en el host.

### 4. Verificar que todos los servicios están en ejecución

```bash
docker compose ps
```

Todos los servicios deben aparecer con estado `healthy` o `running`:

| Contenedor | Estado esperado |
|---|---|
| `sello-postgres` | `healthy` |
| `sello-redis` | `healthy` |
| `sello-rabbitmq` | `healthy` |
| `sello-adminer` | `running` |

### 5. Verificar conectividad

- **Adminer (UI de base de datos):** http://localhost:8080
  - Sistema: `PostgreSQL`, Servidor: `postgresql`, Usuario: `sello`, Contraseña: `sello_dev_pass`
- **RabbitMQ (UI de administración):** http://localhost:15672
  - Usuario: `sello`, Contraseña: `sello_rabbit_dev`

---

## Detener los servicios

```bash
docker compose down
# Para eliminar también los volúmenes de datos:
docker compose down -v
```

---

## Solución de problemas frecuentes

| Problema | Causa probable | Solución |
|---|---|---|
| Puerto `5432` ocupado | PostgreSQL local en ejecución | Detener el servicio local o cambiar el puerto en `.env` |
| Contenedor no llega a `healthy` | Docker sin suficientes recursos | Asignar al menos 2 GB de RAM a Docker |
| `docker compose` no reconocido | Docker Compose v1 instalado | Usar `docker-compose` (con guion) o actualizar Docker |
