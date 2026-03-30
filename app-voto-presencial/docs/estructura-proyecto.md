# Estructura del Proyecto — App Voto Presencial

## Árbol de directorios

```
app-voto-presencial/
├── .devcontainer/
│   └── devcontainer.json       # Configuración para IDE (Java + Node)
├── docs/
│   ├── guia-entorno-desarrollo.md
│   ├── guia-incorporacion-desarrollador.md
│   └── estructura-proyecto.md  # Este archivo
├── src/                        # Estructura para los fuentes
│   ├── api/                    # Directorio destinado para Spring Boot backend
│   └── interfaz/               # Directorio destinado para React frontend
│       └── .gitkeep
└── README.md
```

---

## Mapeo de Responsabilidades

### Directorio `src/api/` (Futuro)
- Actúa como orquestador local. Se encarga de validar tokens con el servicio-autenticacion y almacenar temporalmente el Voto emitido.
- Su base de datos local predefinida es SQLite para tolerancia a desconexión del Spoke.

### Directorio `src/interfaz/` (Futuro)
- Componentes React. Usados de forma estricta y limitada (pantalla táctil) sin interacción externa.
- Estilos SCSS u otra aproximación predeterminada.
- Archivos estáticos asociados (íconos, fuentes gubernamentales).

### Directorio `docs/`
- Albergará flujos M4 y M3-BIS visuales (Mermaid u otro formato equivalente).
- Procedimientos manuales de contingencia cuando un terminal pierde red prolongada.

---

## Fronteras Estrictas
- **NO** dupliques lógica criptográfica. El `servicio-votacion` provee las bibliotecas o endpoints para cifrado.
- El frontend **SOLO** debe hablar con su propia `api/` (BFF - Backend for Frontend), jamás directamente con `infraestructura-compartida`.
