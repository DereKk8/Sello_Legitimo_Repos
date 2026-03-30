# Guía de Incorporación del Desarrollador — Servicio de Votación

## Bienvenido a Sello Legítimo

Este repositorio aloja la lógica central de la urna digital, encargada del ciclo de vida del voto cifrado, la integridad (auditoría) y su envío seguro a través del bus de mensajes.

## Stack del subsistema

- **Backend principal:** Spring Boot 3.x sobre Java 21 con Maven. Implementa endpoints y reglas del dominio de votación compartido entre canales presencial y remoto.
- **Persistencia híbrida:** PostgreSQL para custodia central y SQLite para búfer local/offline en escenarios tipo spoke.
- **Mensajería asíncrona:** RabbitMQ para publicar eventos de voto de forma confiable usando patrón Transactional Outbox.
- **Infraestructura de desarrollo:** Docker Compose compartido para correr el servicio con base de datos, cola y componentes de apoyo.
- **Nota sobre .NET:** El SDK de .NET está disponible en el contenedor de desarrollo compartido para utilidades o herramientas auxiliares, pero no hace parte del runtime base actual de este subsistema.

---

## Flujo de trabajo y Convenciones

### 1. Cargar el entorno
Al igual que los otros repositorios, clona esta carpeta junto a `infraestructura-compartida` y usa el Dev Container según la [Guía de entorno](guia-entorno-desarrollo.md).

### 2. Enfoque de la implementación
- Tu punto de entrada será `src/`.
- Este servicio actuará como una API headless. Implementa los controladores consumibles por las aplicaciones de voto presencial y remoto.
- **Prioridad de Seguridad:** La inmutabilidad es crítica. Los votos recibidos deben cifrarse usando esquemas asimétricos (ej. RSA) antes de tocar la base de datos local y nunca deben alojar datos personales.

### 3. Patrón Transactional Outbox
Para garantizar la entrega de los votos al núcleo nacional a través de RabbitMQ, es obligatorio usar el patrón de bandeja de salida. No realices envíos directos dependientes de red en los endpoints HTTP.

---

## Gestión de cambios
1. Ramifica desde `main` (`feat/receptor-voto-seguro`).
2. Sigue las convenciones de formateo automático inyectadas por el Dev Container.
3. Todas las operaciones principales deben generar una traza en el log inmutable de auditoría (M8).
4. Crea Pull Requests modulares y verificables.
