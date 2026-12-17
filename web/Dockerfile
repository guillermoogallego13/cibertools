# Imagen de la web de Cibertools: nginx con la tabla periódica y el proxy a la API
FROM nginx:alpine
LABEL org.opencontainers.image.title="cibertools-web" \
      org.opencontainers.image.authors="Guillermo Gallego López"
# Fuera la configuración por defecto: va la nuestra con nombre propio
RUN rm /etc/nginx/conf.d/default.conf
COPY cibertools.conf /etc/nginx/conf.d/cibertools.conf
COPY html/ /usr/share/nginx/html/
