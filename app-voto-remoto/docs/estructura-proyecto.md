# Estructura del Proyecto — App Voto Remoto

## Árbol de directorios

```
app-voto-remoto/
├── .devcontainer/
│   └── devcontainer.json       # IDE Docker (Node 20, Java 21, links de RED)
├── docs/
│   ├── guia-entorno-desarrollo.md
│   ├── guia-incorporacion-desarrollador.md
│   └── estructura-proyecto.md  # Este archivo
├── src/                        # Destinado a fuentes
│   ├── api/                    # Spring Boot backend
│   └── interfaz/               # React frontend portal ciudadano
│       └── .gitkeep
└── README.md
```

---

## Mapeo de Responsabilidades

### Directorio `src/api/` (Futuro)
- El servidor backend de este proxy. Maneja sesiones temporales en Redis, despacha peticiones al `servicio-autenticacion` e interactúa con el `servicio-votacion`.
- Maneja rate-limiting, protección CSRF sólida por sesión web del ciudadano.

### Directorio `src/interfaz/` (Futuro)
- Aplicación de una sola página (SPA) que expone el flujo guiado.
- Manejo asíncrono robusto (peticiones a la API en espera).

### Directorio `docs/`
- Arquitectura general para la mitigación y modelado de amenazas en el flujo online público.
- Explicaciones funcionales (cómo interactúa M3 con M4 bajo modo remoto).

---

## Fronteras Estrictas
- **NO DEBE** guardarse estado de base de datos SQL localmente en este repo. Todo estado en reposo transitorio debe viajar a Redis de la infraestructura.
- **NO DEBE** comunicarse con la base de datos de auditorías. Siempre se lo envia vía rabbitMQ a los exchanges dedicados centralizados.
