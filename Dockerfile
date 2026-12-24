FROM python:3.13.7

WORKDIR /app

COPY . .

RUN pip install -r requirements-dev.txt

CMD ["python", "main.py"]
```[cite: 7]

*Nota importante:* El comando `RUN pip install -r requirements-dev.txt` requiere que también exista un archivo llamado `requirements-dev.txt` en la misma carpeta; si aún no lo tienes, asegúrate de crearlo antes de construir la imagen.

### 2. Construye la imagen y crea el contenedor
En tu imagen el profesor muestra `docker create <nombre de la imagen>` y `docker start <nombre del contenedor>`[cite: 7], pero ten en cuenta un detalle técnico de Docker: para que exista una imagen antes de crear el contenedor, primero se construye con `docker build`.

Abre la terminal en la carpeta donde guardaste el `Dockerfile` y ejecuta:

1. **Construir la imagen** (reemplaza `mi-generador` por el nombre que prefieras, y no olvides el punto `.` al final):
   ```bash
   docker build -t mi-generador .
