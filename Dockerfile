# Dockerfile

# Usamos una imagen base de Python
FROM python:3.9-slim

# Definimos el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiamos el archivo de dependencias
COPY requirements.txt requirements.txt

# Instalamos las dependencias con pip
RUN pip install -r requirements.txt

# Copiamos el resto de los archivos del proyecto
COPY . .

# Indicamos el comando que se ejecutará al iniciar el contenedor
CMD ["python", "app.py"]




# Verificar versión
docker --version

# Descargar imagen
docker pull nginx

# Listar imágenes
docker images

# Ejecutar un contenedor
docker run -d -p 8080:80 nginx

# Ver contenedores activos
docker ps

# Detener contenedor
docker stop <container_id>