# Guía de Incorporación del Desarrollador — Servicio de Autenticación

## Bienvenido a Sello Legítimo

Este repositorio contiene la lógica encargada de verificar la identidad de los votantes y emitir los tokens de activación de terminal para garantizar el principio de voto único.

## Stack del subsistema

- **Backend principal:** Spring Boot 3.x sobre Java 21 con Maven. Aquí vive toda la lógica de autenticación, validación de identidad y emisión de tokens de activación.
- **Base de datos relacional:** PostgreSQL (esquema de autenticación) para estados de participación, trazas operativas y datos de soporte del proceso de verificación.
- **Caché y sesiones:** Redis para datos temporales de autenticación, control de expiración y optimización de consultas frecuentes.
- **Integración de infraestructura:** Docker Compose compartido para ejecutar el servicio junto con sus dependencias en un entorno reproducible.
- **Nota sobre .NET:** El SDK de .NET está disponible en el contenedor de desarrollo compartido para utilidades o herramientas auxiliares, pero no hace parte del runtime base actual de este subsistema.

---

## Flujo de trabajo y Convenciones

### 1. Preparación del Entorno
Antes de escribir código, asegúrate de levantar el entorno correctamente siguiendo la [Guía de entorno de desarrollo](guia-entorno-desarrollo.md). Toda la codificación se debe realizar *dentro* del Dev Container.

### 2. Dónde implementar
- Todo el código fuente en Java (Spring Boot) debe residir en `src/main/java`.
- Las pruebas automatizadas (unitarias e integración) deben ir en `src/test/java`.
- No modificar archivos de `infraestructura-compartida` para necesidades locales temporales.

### 3. Principio de Separación Identidad/Voto
**Regla crítica:** Este servicio *solo* maneja identidades y tokens. **Bajo ninguna circunstancia** debe importar o interactuar directamente con entidades que representen un "Voto". El acoplamiento se rompe a través del modelo de tokens de activación.

---

## Proceso de contribución

1. Crea una rama descriptiva a partir de `main` (ej: `feat/m3-verificacion-biometrica`).
2. Implementa la lógica siguiendo los patrones de diseño establecidos en el equipo.
3. Asegura una cobertura de pruebas adecuada, especialmente para casos de borde de seguridad.
4. Abre un Pull Request (PR) detallando los cambios y vinculando al ticket de requerimiento en GitHub.
