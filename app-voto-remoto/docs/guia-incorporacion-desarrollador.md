# Guía de Incorporación del Desarrollador — App Voto Remoto

## Bienvenido a Sello Legítimo

Este repositorio representa el portal del ciudadano. Es la aplicación en contacto directo con votantes vía web desde sus dispositivos personales, proveyendo un flujo seguro con base en OTP y la emisión al búfer cifrado seguro.

## Stack del subsistema

- **Backend (API/orquestador):** Spring Boot 3.x sobre Java 21 con Maven. Centraliza reglas del flujo remoto, validaciones y coordinación con servicios de autenticación/votación.
- **Frontend (portal ciudadano):** React con Node.js 20 y Vite. Implementa la UI web de autenticación, selección y confirmación del voto remoto.
- **Servicios de soporte:** Redis para sesiones/estado transitorio, PostgreSQL para persistencia relacional y RabbitMQ para integración asíncrona con otros componentes.
- **Infraestructura de desarrollo:** Docker Compose compartido para levantar localmente todas las dependencias que requiere el portal.
- **Nota sobre .NET:** El SDK de .NET está disponible en el contenedor de desarrollo compartido para utilidades o herramientas auxiliares, pero no hace parte del runtime base actual de este subsistema.

---

## Flujo de trabajo y Convenciones

### 1. Preparación del Entorno
Sigue los pasos documentados en la [Guía de entorno](guia-entorno-desarrollo.md). El contenedor provisiona el SDK de Java 21 y Node.js 20, enlazando RabbitMQ, Redis, y PostgreSQL centralizados.

### 2. Dónde implementar
- La interfaz del Portal (React) debe desarrollarse en `src/interfaz`.
- El API backend / orquestador (Spring Boot) debe desarrollarse en `src/api`.

### 3. Consideraciones Críticas
- **Seguridad UX:** El flujo de autenticación remota requiere el ingreso validado de OTP, y está totalmente desacoplado de la decisión material de los candidatos.
- **Trazabilidad (M8 partial):** Esta aplicación no es "offline-first". Si la red hacia el núcleo remoto o bases de datos no es estable, el voto debe denegarse al instante y notificar al usuario.
- **Transparencia M11:** El módulo de resultados se expone aquí limitando la vista de "voto totalizado" a cuando se levante explícitamente la bandera `votos_abiertos=true`.

---

## Proceso de contribución

1. Comienza una rama de feature desde `main` (`feature/otp-sms`).
2. Codifica cumpliendo las directrices Lint de Node para el frontend y de Sonar/Checkstyle paramétricas para Spring.
3. El frontend de React usará peticiones protegidas por token temporal de sesión.
4. Cualquier refactor de endpoint debe ir documentado en un Swagger embebido en Spring.
5. Abre PR.
