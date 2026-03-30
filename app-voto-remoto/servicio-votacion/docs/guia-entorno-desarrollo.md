# Guía de Entorno de Desarrollo — Servicio de Votación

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
git clone https://github.com/At-Sovereign-Technologies/servicio-votacion.git
```

### 2. Abrir el Dev Container

```bash
cd servicio-votacion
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

```bash
java -version       # Esperado: openjdk 21...
dotnet --list-sdks  # Esperado: 8.0.x
mvn -version        # Esperado: Apache Maven 3.9...
pg_isready -h postgresql -U sello
redis-cli -h redis -a sello_redis_dev ping
dotnet-ef --version
```

---

## Variables de entorno pre-configuradas

| Variable | Valor por defecto |
|---|---|
| `SPRING_DATASOURCE_URL` | `jdbc:postgresql://postgresql:5432/sello_bd` |
| `SPRING_DATASOURCE_USERNAME` | `sello` |
| `SPRING_DATASOURCE_PASSWORD` | `sello_dev_pass` |
| `SPRING_RABBITMQ_HOST` | `rabbitmq` |
| `SPRING_RABBITMQ_USERNAME` | `sello` |
| `SPRING_RABBITMQ_PASSWORD` | `sello_rabbit_dev` |
| `AUTENTICACION_URL` | `http://host.docker.internal:8081` |
| `SPRING_PROFILES_ACTIVE` | `desarrollo` |

---

## Puertos disponibles desde el host

| Puerto | Servicio |
|---|---|
| `8082` | API REST del servicio de votación |
| `5432` | PostgreSQL |
| `5672` / `15672` | RabbitMQ AMQP / UI |
| `8080` | Adminer |
