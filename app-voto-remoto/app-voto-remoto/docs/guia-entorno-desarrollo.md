# Guía de Entorno de Desarrollo — App Voto Remoto

## Prerrequisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (v24+)
- [VS Code](https://code.visualstudio.com/) con la extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- Git
- El repositorio `infraestructura-compartida` clonado en la misma carpeta padre

---

## Pasos para abrir el Dev Container

### 1. Clonar los repositorios necesarios

```bash
git clone https://github.com/At-Sovereign-Technologies/infraestructura-compartida.git
git clone https://github.com/At-Sovereign-Technologies/app-voto-remoto.git
```

### 2. Abrir el Dev Container

```bash
cd app-voto-remoto
code .
# Clic en "Reopen in Container" cuando VS Code lo sugiera
```

O desde la paleta de comandos (`Ctrl+Shift+P`):
```
Dev Containers: Reopen in Container
```

Durante la creación del contenedor se ejecuta automáticamente `.devcontainer/post-create.sh`, que:

- instala utilidades de conectividad usadas por la guía (`pg_isready`, `redis-cli`)
- instala `dotnet-ef` como herramienta global de .NET
- restaura dependencias de .NET, Maven y Node cuando el proyecto las define

### 3. Verificar el entorno

Desde la terminal integrada dentro del contenedor:

```bash
# Verificar Java
java -version
# Esperado: openjdk 21...

# Verificar Node (para el portal ciudadano)
node -v
# Esperado: v20.x.x

# Verificar Maven
mvn -version

# Verificar .NET
dotnet --list-sdks
# Esperado: 8.0.x

# Verificar conectividad PostgreSQL
pg_isready -h postgresql -U sello

# Verificar conectividad Redis (sesiones y OTP)
redis-cli -h redis -a sello_redis_dev ping
# Esperado: PONG

# Verificar RabbitMQ
curl -s http://sello:sello_rabbit_dev@rabbitmq:15672/api/overview | grep -o '"product_name":"[^"]*"'
# Esperado: "product_name":"RabbitMQ"

# Verificar herramienta EF Core
dotnet-ef --version
```

---

## Variables de entorno pre-configuradas

| Variable | Valor por defecto |
|---|---|
| `SPRING_DATASOURCE_URL` | `jdbc:postgresql://postgresql:5432/sello_bd` |
| `SPRING_DATASOURCE_USERNAME` | `sello` |
| `SPRING_DATASOURCE_PASSWORD` | `sello_dev_pass` |
| `SPRING_REDIS_HOST` | `redis` |
| `SPRING_REDIS_PASSWORD` | `sello_redis_dev` |
| `SPRING_RABBITMQ_HOST` | `rabbitmq` |
| `SPRING_RABBITMQ_USERNAME` | `sello` |
| `SPRING_RABBITMQ_PASSWORD` | `sello_rabbit_dev` |
| `SPRING_PROFILES_ACTIVE` | `desarrollo` |
| `VITE_API_BASE_URL` | `http://localhost:8084` |

---

## Puertos disponibles desde el host

| Puerto | Servicio |
|---|---|
| `8084` | API REST del voto remoto |
| `3002` | Portal ciudadano React |
| `5432` | PostgreSQL |
| `6379` | Redis |
| `5672` / `15672` | RabbitMQ AMQP / UI |
| `8080` | Adminer |
