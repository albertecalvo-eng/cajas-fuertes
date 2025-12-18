FROM ubuntu

# Actualización e instalación de los servicios necesarios
RUN apt update && apt install vim nano curl apache2 -y