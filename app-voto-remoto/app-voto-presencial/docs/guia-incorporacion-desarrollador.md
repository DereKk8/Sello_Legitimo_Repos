# Guía de Incorporación del Desarrollador — App Voto Presencial

## Bienvenido a Sello Legítimo

Este repositorio es la puerta de entrada para el votante físico. Incluye el backend en Spring Boot para operar un terminal local y la interfaz React que se mostrará en los puntos de votación (spokes).

## Stack del subsistema

- **Backend (API local):** Spring Boot 3.x sobre Java 21 con Maven. Aquí se implementan endpoints del flujo presencial y reglas de negocio del terminal.
- **Frontend (terminal de votación):** React con Node.js 20 y Vite. Aquí se desarrolla la experiencia de votación que usa el jurado/votante en mesa.
- **Persistencia y sincronización:** SQLite para operación local cuando hay desconexión; PostgreSQL y RabbitMQ del núcleo para sincronizar eventos/votos cuando se restablece conectividad.
- **Infraestructura de desarrollo:** Docker Compose compartido para levantar dependencias estándar (base de datos, mensajería, caché) de forma consistente entre equipos.
- **Nota sobre .NET:** El SDK de .NET está disponible en el contenedor de desarrollo compartido para utilidades o herramientas auxiliares, pero no hace parte del runtime base actual de este subsistema.

---

## Flujo de trabajo y Convenciones

### 1. Preparación del Entorno
Garantiza que el `docker-compose.yml` base se esté ejecutando en `infraestructura-compartida` y usa este Dev Container. Al tener React, necesitarás terminales separadas en VS Code:
- Terminal 1: Para compilar y correr el backend `api/` (Spring Boot).
- Terminal 2: Para iniciar `npm run dev` en `interfaz/` (React).

### 2. Dónde Implementar
- Todo el back-end en Java reside en `src/api` (rutas provistas por la plantilla futura).
- Toda la UI en React residirá en `src/interfaz`.

### 3. Consideraciones Híbridas (Spoke)
Aquí se asume que las mesas presenciales pueden desconectarse de la red. Codifica siempre pensando que el servicio de autenticación (`http://host.docker.internal:8081`) o votación remota podría no estar disponible, operando en SQLite local antes de sincronizar.

---

## Proceso de contribución

1. Crea ramas descriptivas prefijadas (ej: `feat/impresion-vvpat` o `fix/terminal-ui`).
2. Sigue las reglas de ESLint/Prettier configuradas globalmente en este Dev Container para el frontend.
3. Para la API Spring Boot, verifica con Unit Tests antes de commitear.
4. Genera Pull Requests solicitando la revisión de al menos un ingeniero líder.
