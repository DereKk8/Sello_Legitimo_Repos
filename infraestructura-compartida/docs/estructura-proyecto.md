# Estructura del Proyecto — Infraestructura Compartida

## Árbol de directorios

```
infraestructura-compartida/
├── .devcontainer/
│   └── devcontainer.json       # Devcontainer de referencia para este repo
├── docs/
│   ├── guia-entorno-desarrollo.md
│   ├── guia-incorporacion-desarrollador.md
│   └── estructura-proyecto.md  # Este archivo
├── src/
│   └── .gitkeep                # Placeholder — no agregar archivos aquí
├── docker-compose.yml          # Definición de todos los servicios de soporte
├── .env.ejemplo                # Plantilla de variables de entorno
└── README.md
```

---

## Responsabilidad de cada elemento

| Elemento | Responsabilidad |
|---|---|
| `docker-compose.yml` | Define PostgreSQL, Redis, RabbitMQ y Adminer como servicios reutilizables |
| `.env.ejemplo` | Documenta todas las variables de entorno requeridas con valores seguros para desarrollo |
| `.devcontainer/` | Configuración del entorno de desarrollo para contribuir a este repositorio |
| `docs/` | Toda la documentación del repositorio |
| `src/` | Reservado — estructura vacía para consistencia entre repositorios |

---

## Reglas estrictas de esta estructura

> ⛔ **No agregar** esquemas SQL, datos de prueba ni scripts de inicialización de base de datos.
> Esa responsabilidad pertenece a cada subsistema al momento de implementación.

> ⛔ **No agregar** código de aplicación, lógica de negocio ni servicios simulados.

> ✅ **Sí agregar** nuevas variables a `.env.ejemplo` cuando un subsistema requiera un nuevo servicio de infraestructura.

> ✅ **Sí agregar** nuevos servicios a `docker-compose.yml` solo cuando sean infraestructura transversal (p. ej., un nuevo motor de base de datos adoptado por todos).

---

## Relación con otros repositorios

Todos los `devcontainer.json` de los subsistemas referencian el `docker-compose.yml` de este repositorio:

```json
"dockerComposeFile": "../../infraestructura-compartida/docker-compose.yml"
```

Esto garantiza que todos los entornos de desarrollo arrancan con la misma configuración de infraestructura.
