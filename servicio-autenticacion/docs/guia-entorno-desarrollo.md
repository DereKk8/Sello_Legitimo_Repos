# Guía de Entorno de Desarrollo — Servicio de Autenticación

## Prerrequisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (v24+)
- [VS Code](https://code.visualstudio.com/) con la extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- Git
- El repositorio `infraestructura-compartida` clonado localmente en la misma carpeta padre

---

## Pasos para abrir el Dev Container

### 1. Clonar los repositorios necesarios

```bash
# Estructura esperada en disco:
# proyectos/
#   infraestructura-compartida/   ← clonar primero
#   servicio-autenticacion/       ← este repo

git clone https://github.com/At-Sovereign-Technologies/infraestructura-compartida.git
git clone https://github.com/At-Sovereign-Technologies/servicio-autenticacion.git
```

### 2. Abrir el Dev Container

```bash
cd servicio-autenticacion
code .
# VS Code mostrará: "Folder contains a Dev Container configuration. Reopen in Container?"
# Hacer clic en "Reopen in Container"
```

O desde la paleta de comandos (`Ctrl+Shift+P`):
```
Dev Containers: Reopen in Container
```

### 3. Esperar la construcción del entorno

VS Code descargará las imágenes necesarias y levantará los servicios de infraestructura automáticamente. Este proceso puede tardar entre 2 y 5 minutos la primera vez.

Durante la creación del contenedor se ejecuta automáticamente `.devcontainer/post-create.sh`, que:

- instala utilidades de conectividad usadas por la guía (`pg_isready`, `redis-cli`)
- instala `dotnet-ef` como herramienta global de .NET
- restaura dependencias de .NET, Maven y Node cuando el proyecto las define

### 4. Verificar el entorno

Desde la terminal integrada dentro del contenedor:

```bash
# Verificar Java
java -version
# Esperado: openjdk 21...

# Verificar .NET
dotnet --list-sdks
# Esperado: 8.0.x

# Verificar Maven
mvn -version
# Esperado: Apache Maven 3.9...

# Verificar conectividad con PostgreSQL
pg_isready -h postgresql -U sello
# Esperado: postgresql:5432 - accepting connections

# Verificar conectividad con Redis
redis-cli -h redis -a sello_redis_dev ping
# Esperado: PONG

# Verificar herramienta EF Core
dotnet-ef --version
```

---

## Variables de entorno pre-configuradas

El `devcontainer.json` inyecta automáticamente las siguientes variables:

| Variable | Valor por defecto |
|---|---|
| `SPRING_DATASOURCE_URL` | `jdbc:postgresql://postgresql:5432/sello_bd` |
| `SPRING_DATASOURCE_USERNAME` | `sello` |
| `SPRING_DATASOURCE_PASSWORD` | `sello_dev_pass` |
| `SPRING_REDIS_HOST` | `redis` |
| `SPRING_REDIS_PASSWORD` | `sello_redis_dev` |
| `SPRING_PROFILES_ACTIVE` | `desarrollo` |

---

## Puertos disponibles desde el host

| Puerto | Servicio |
|---|---|
| `8081` | API REST del servicio de autenticación |
| `5432` | PostgreSQL |
| `6379` | Redis |
| `8080` | Adminer (explorador de base de datos) |
