# 1. Empezamos desde una imagen base que ya tiene Python, TF, Sklearn...
FROM jupyter/tensorflow-notebook:latest

# 2. Cambiamos al usuario root temporalmente para poder instalar cosas
USER root

# 3. (Opcional) Instalo 'nano' por si necesito editar algo dentro del contenedor
RUN apt-get update && apt-get install -y nano

# 4. Regresamos al usuario normal 'jovyan'
USER jovyan

# 5. Copiamos el archivo de requisitos que CREAREMOS AHORA
COPY requirements.txt /tmp/

# 6. Instalamos las bibliotecas de Python de ese archivo
RUN pip install --no-cache-dir -r /tmp/requirements.txt