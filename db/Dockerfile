# Imagen de la base de datos de Cibertools: PostgreSQL 18 con la tabla ya cargada
FROM postgres:18-alpine
LABEL org.opencontainers.image.title="cibertools-db" \
      org.opencontainers.image.authors="Guillermo Gallego López"
# Todo lo que hay en /docker-entrypoint-initdb.d se ejecuta en el primer arranque
COPY cibertools.sql /docker-entrypoint-initdb.d/01-cibertools.sql
