# Estructura del Proyecto — Servicio de Autenticación

## Árbol de directorios

```
servicio-autenticacion/
├── .devcontainer/
│   └── devcontainer.json       # Configuración del entorno de desarrollo (VS Code)
├── docs/
│   ├── guia-entorno-desarrollo.md
│   ├── guia-incorporacion-desarrollador.md
│   └── estructura-proyecto.md  # Este archivo
├── src/                        # Estructura base para el código fuente Java
│   └── .gitkeep                
└── README.md
```

---

## Mapeo de Responsabilidades

### Directorio `src/` (Futuro)
Cuando comience la implementación, `src/` albergará el proyecto Spring Boot. Toda la lógica de negocio debe residir aquí:
- **`src/main/java/co/sello/autenticacion/...`**: Paquetes de modelos (censo simulado, tokens), repositorios, servicios y controladores REST.
- **`src/main/resources/`**: Archivos de configuración de aplicación (`application.yml`).

### Directorio `docs/`
Toda la documentación técnica específica de la autenticación. Aquí se documentarán los diagramas de secuencia del apretón de manos (M3-BIS) y esquemas de API.

### Directorio `.devcontainer/`
Contiene la configuración del contenedor que provee el entorno local (Java 21, Maven) e interactúa vía red Docker con `infraestructura-compartida`.

---

## Fronteras Estrictas
- **NO DEBE** existir código de interfaz gráfica (UI) en este repositorio.
- **NO DEBE** persistirse aquí la configuración de infraestructura como Docker Compose (delegado a `infraestructura-compartida`).
