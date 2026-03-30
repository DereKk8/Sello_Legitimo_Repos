# Estructura del Proyecto — Servicio de Votación

## Árbol de directorios

```
servicio-votacion/
├── .devcontainer/
│   └── devcontainer.json       # Dev Container (Java 21 + extensiones)
├── docs/
│   ├── guia-entorno-desarrollo.md
│   ├── guia-incorporacion-desarrollador.md
│   └── estructura-proyecto.md  # Este archivo
├── src/                        # Punto de entrada para el fuente (Spring Boot)
│   └── .gitkeep
└── README.md
```

---

## Mapeo de Responsabilidades

### Directorio `src/` (Futuro)
Punto de montaje para el proyecto back-end. Deberá contener:
- **Modelos de Dominio:** Entidades `Voto`, `Acta`, `EntradaAuditoria`.
- **Capa Híbrida:** Configuración dual de base de datos para funcionar en modo _oficial_ (PostgreSQL) y modo _terminal aislado_ (SQLite).
- **Integración asíncrona:** Lógica de publicadores hacia RabbitMQ.

### Directorio `docs/`
Glosario arquitectónico, incluyendo documentación criptográfica (cómo y dónde se almacena la clave pública para cifrado del voto) y el diseño WORM del registro de auditoría.

---

## Fronteras Estrictas
- **NO** se manejan aquí flujos intermedios del elector. Este servicio recibe el material cuando la intención de voto ya es definitiva.
- **NO** almacena tokens de apretón de manos; se delega la validación de los mismos al `servicio-autenticacion`.
