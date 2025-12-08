FROM ubuntu

# Actualización e instalación de los servicios necesarios
RUN apt update && apt install vim nano curl apache2 -y 


# Copia de los archivos a servir
COPY var/www/html/ /var/www/html
COPY home/administrador/apuntes /home/usuario1/apuntes