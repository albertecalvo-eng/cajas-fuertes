FROM ubuntu

# Actualización e instalación de los servicios necesarios
RUN apt update && apt install vim nano curl apache2 -y

# Habilitar los modulos para autenticación Digest
RUN a2enmod auth_digest && a2enmod authz_groupfile


# Copia de los archivos a servir
COPY var/www/html/ /var/www/html
COPY home/administrador/apuntes /home/usuario1/apuntes
COPY home/administrador/git/webs/ /var/www/webs