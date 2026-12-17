# Cibertools

Tabla periódica de las herramientas de ciberseguridad (P14, Portainer · 2º ASIR · IES Politécnico Jesús Marín).

| Servicio | Imagen | Función |
|---|---|---|
| cibertools-db | guillermoogallego/cibertools-db:1.0 | PostgreSQL 18 con la tabla `herramienta` cargada en el primer arranque |
| cibertools-api | guillermoogallego/cibertools-api:1.0 | API REST (Flask) con el CRUD |
| cibertools-web | guillermoogallego/cibertools-web:1.0 | nginx con la web y el proxy `/api/` |
| cibertools-adminer | adminer | Panel de la base de datos (solo en 127.0.0.1:8085) |

Despliegue: Portainer > Stacks > Add stack > Repository, fichero `compose.yaml`, variable `DB_PASSWORD`.
