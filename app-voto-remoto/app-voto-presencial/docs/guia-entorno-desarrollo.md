# Guía de Entorno de Desarrollo — App Voto Presencial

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
git clone https://github.com/At-Sovereign-Technologies/app-voto-presencial.git
```

### 2. Abrir el Dev Container

```bash
cd app-voto-presencial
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
# Verificar Java (para la API)
java -version
# Esperado: openjdk 21...

# Verificar Node (para la interfaz del terminal)
node -v
# Esperado: v20.x.x

# Verificar Maven
mvn -version

# Verificar .NET
dotnet --list-sdks
# Esperado: 8.0.x

# Verificar conectividad con PostgreSQL
pg_isready -h postgresql -U sello
# Esperado: postgresql:5432 - accepting connections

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
| `AUTENTICACION_URL` | `http://host.docker.internal:8081` |
| `VOTACION_URL` | `http://host.docker.internal:8082` |
| `SPRING_PROFILES_ACTIVE` | `desarrollo` |
| `VITE_API_BASE_URL` | `http://localhost:8083` |

---

## Puertos disponibles desde el host

| Puerto | Servicio |
|---|---|
| `8083` | API REST del terminal presencial |
| `3001` | Interfaz React del terminal |
| `5432` | PostgreSQL |
| `8080` | Adminer |
