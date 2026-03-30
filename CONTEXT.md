# CONTEXT.md

## Proposito del workspace

Este workspace es una plantilla base para equipos de desarrollo.

Su alcance actual es exclusivamente:
- Configuracion de entorno local con Docker Compose.
- Configuracion de Dev Containers por repositorio.
- Estructura inicial de carpetas y documentacion de onboarding.

## Restriccion de alcance

No se incluye:
- Logica de negocio.
- Implementaciones funcionales.
- Datos de dominio o semillas de prueba.
- Artefactos compilados.

## Componentes de soporte de entorno

La infraestructura compartida levanta servicios base para desarrollo:
- PostgreSQL
- Redis
- RabbitMQ
- Adminer
- Contenedor de workspace para Dev Containers

## Convencion para los equipos

Cada equipo debe implementar funcionalidad en sus repositorios de servicio correspondientes.
Toda definicion de dominio, migraciones, seeds y mocks funcionales debe mantenerse fuera de esta base comun.
