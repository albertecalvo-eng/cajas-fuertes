# HowTo
Comando para levantar el server
docker run -it -v "$PWD/etc/apache2/apache2.conf":/etc/apache2/apache2.conf -v "$PWD/etc/apache2/ports.conf":/etc/apache/ports.conf -p 8080:80 miapache:1 bash

Página principal configurada con DirectoryIndex nombreDePágina

Indexación configurada con -Indexex (todos o ninguna opcion tienen que llevar signo +/-)