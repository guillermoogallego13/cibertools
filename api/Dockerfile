# Imagen de la API de Cibertools: Flask + gunicorn
FROM python:3.13-slim
LABEL org.opencontainers.image.title="cibertools-api" \
      org.opencontainers.image.authors="Guillermo Gallego López"
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY cibertools_api.py .
# Usuario sin privilegios para ejecutar la API
RUN useradd --system --no-create-home cibertools
USER cibertools
EXPOSE 8000
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "2", "cibertools_api:app"]
