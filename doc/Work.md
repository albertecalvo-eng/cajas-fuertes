# HowTo
## 4.1.1 Levantar el server
    ~~~
    docker run -it -v "$PWD/etc/apache2/apache2.conf":/etc/apache2/apache2.conf -v "$PWD/etc/apache2/ports.conf":/etc/apache2/ports.conf -v "$PWD/etc/apache2/contr_digest":/etc/apache2/contr_digest -v "$PWD/etc/apache2/groups":/etc/apache2/groups -v "$PWD/etc/apache2/sites-available/site01.conf":/etc/apache2/sites-available/site01.conf -v "$PWD/etc/apache2/sites-available/site02.conf":/etc/apache2/sites-available/site02.conf -v "$PWD/etc/apache2/sites-available/site03.conf":/etc/apache2/sites-available/site03.conf -v "$PWD/etc/apache2/sites-available/site04.conf":/etc/apache2/sites-available/site04.conf -p 8000:80 -p 8080:8080 -p 8081:8081 -p 8082:8082 -p 8083:8083 -p 8084:8084 miapache:5 bash
    ~~~

## 4.1.2 Configurar página de inicio
    Página principal configurada con `DirectoryIndex nombreDePágina`
    [Documentación DirectoryIndex](https://httpd.apache.org/docs/2.4/mod/core.html#options)

## 4.1.3 Deshabilitar la indexación de una carpeta
    Indexación configurada con `-Indexes` (todos o ninguna opcion tienen que llevar signo +/-)
    [Documentación indices](https://httpd.apache.org/docs/2.4/mod/mod_dir.html#directoryindex)

## 4.1.4 Personalizar el mensaje de error 404
    Añadido mensaje de 404 añadiendo la línea `ErrorDocument 404 "mensaje"`
    [Documentación ErrorDocument](https://httpd.apache.org/docs/2.4/mod/core.html#errordocument)

## 4.1.5 Redirigir una ruta a otra carpeta del servidor
    Resuelto con un Alias y sus permisos en Directory
    [Documentación alias](https://httpd.apache.org/docs/2.4/mod/mod_alias.html#alias)

## 4.1.6 Redirigir una extensión a otra URL externa
    Resuelto con `Redirect "extensionDePagina" "urlDestino"`
    [Documentación Redirect](https://httpd.apache.org/docs/2.4/mod/mod_alias.html#redirect)

## 4.1.7 Modificar el puerto de escucha del servidor 
    Resuelto cambiando el puerto en ports.conf (Estaba mal configurado el volumen y no sincronizaba el archivo).

## 4.2 Crear usuarios, grupos y restringir acceso a archivos y carpetas
    Resuelto habilitando auth_digest y authz_groupfile en el Dockerfile para que el servidor arranque con todo habilitado.
    Usuarios creados con el comando: `htdigest ficheroDeContraseñas "nombreDeDominio" nombreDeUsuario` (pide contraseña al ejecutarlo).
    Grupos hecho a mano en el archivo groups `nombreGrupo: usuario1 usuario2...`.
    Directorio configurados individualmente en apache2.conf

## 4.3 Servir varias páginas en el mismo servidor con VirtualHost
    Puertos abiertos en ports.conf
    VirtualHost creados en los archivos site0x.conf para cada pagina.
    Webs habilitadas con a2ensite site0x.conf