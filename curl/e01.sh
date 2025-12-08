#!/bin/bash

# Es una forma en Bash de extraer el directorio donde se encuenta el script actual. La almaceno en la variable path
path=${0%/*}

# 01 Debes almacenar en el fichero en `$path/resultados/index.out` lo que retorna al pedirle el recurso en "http://localhost:8080/index.html"
curl http://localhost:8080/index.html > "$path/resultados/index.out"

# 02 Debes almacenar en el fichero en `$path/resultados/indice.out` lo que retorna al pedirle el recurso en "http://localhost:8080/indice.html"
curl http://localhost:8080/indice.html > "$path/resultados/indice.out"

# 03 Debes almacenar en el fichero en `$path/resultados/alumnos.out` lo que retorna al pedirle el recurso en "http://localhost:8080/personal/alumnos.html"
curl http://localhost:8080/personal/alumnos.html > "$path/resultados/alumnos.out"

# 04 Debes almacenar en el fichero en `$path/resultados/profesores.out` lo que retorna al pedirle el recurso en "http://localhost:8080/personal/profesores.html"
curl http://localhost:8080/personal/profesores.html > "$path/resultados/profesores.out"

# 05 Debes almacenar en el fichero en `$path/resultados/root.out` lo que retorna al pedirle el recurso en "http://localhost:8080/"
curl http://localhost:8080/ > "$path/resultados/root.out"

# 06 Debes almacenar en el fichero en `$path/resultados/notFound.out` lo que retorna al pedirle el recurso en "http://localhost:8080/xyz"
curl http://localhost:8080/xyz > "$path/resultados/notFound.out"

# 07 Debes almacenar en el fichero en `$path/resultados/apuntesPDF.out` lo que retorna al pedirle el recurso en "http://localhost:8080/apuntes/file.pdf"
curl http://localhost:8080/apuntes/file.pdf > "$path/resultados/apuntesPDF.out"

# 08 Debes almacenar en el fichero en `$path/resultados/mec.out` lo que retorna al pedirle el recurso en "http://localhost:8080/portal"
curl http://localhost:8080/portal > "$path/resultados/mec.out"
