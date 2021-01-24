# README

## Para qué es este repo?

Este repo describe una serie de especificaciones para la administración y configuración de un servidor Apache y los recursos que éste debe servir. 

## Concreciones sobre especificaciones

Instala un servidor Apache2 en una máquina virtual Ubuntu Server `16.05`. Copia los ficheros de este repo que necesites en tu máquina virtual según especificaciones. Copia los ficheros de tu máquina virtual conforme los vayas creando/modificando a este repo para que sea posible su comprobación.

### Primer ejercicio (Configuración de un servidor Web)

Asegúrate que tienes cargado el fichero `apache2.conf` y `ports.conf` del repo en el entorno donde ejecutes apache2. Asegúrate que no tienes ningún `VirtualHost` habilitado, borrando todas las entradas de configuración de `etc/apache2/sites-avaliable`.

En el directorio `var/www/html`, tienes unos archivos que apache deberá servir:

```
.
└── var
    └── www
        └── html
            ├── index.html
            ├── indice.html
            └── personal
                ├── alumnos.html
                └── profesores.html
```

* Configura Apache2 para que sirva estos ficheros. Comprueba que funciona correctamente abriendo el navegador desde tu máquina cliente y establece conexiones con cada uno de los arquivos (`http://<IP_MAQ_VIRT>/<nombreArchivo>`). Prueba también a acceder a la IP del servidor sin indicar ningún arquivo (`http://<IP_MAQ_VIRT>/`).

* Haz las modificaciones adecuadas para que se sirva por defecto el archivo `indice.html` en lugar de `index.html`

* Haz las modificaciones que sean necesarias para que en el directorio personal no se muestre el listado de archivos cuando se pide la raíz del mismo.

* Modifica el mensaje para el código de error `404` y que textualmente indique esta frase `The resource you requested is not found`.

* Copia el directorio `home/administrador/apuntes` en el `home` de un usuario administrador que deberás crear. Crea un alias para que este directorio sea accesible desde `http://<IP_MAQ_VIRT>/apuntes`.

* Crea una redirección, de modo que cuando se haga una petición a `http://<IP_MAQ_VIRT>/portal`, se redirija a la pájina `http://www.educacionyfp.gob.es/portada.html`

* Modifica el puerto en el que escuchará el servidor Apache a `8080`

* Realiza las peticiones que se indican en el fichero `curl/e01.sh`. Debes sustituir las líneas `TODO` por la instrucción adecuada.

### Segundo ejercicio (Control de acceso)

En el directorio `var/www/html`, se han añadido una nueva carpeta privada donde los recursos serán servidos de acuerdo a una política de accesos:

* María, es profesora y su username es `maria`.
* Paco, es alumno y su username es `paco`.
* Paco está incluído en el grupo de `alumnos`. María en el de `profesores`.
* María y ningún otro debe acceder al recurso: `privado/maria.priv`.
* Paco y ningún otro debe acceder al recurso: `privado/paco.priv`.
* Alumnos y profesores podrán acceder a los recursos en: `privado/comun-alumnos/`.
* Exclusivamente los profesores podrán acceder a los recursos en: `privado/comun-profesores/`.
* El dominio de autenticación será `ies.net`.

La autenticación será Digest para cualquier usuario. Las credenciales serán el para María y Paco: `mar1a` y `pac0` respectivamente.

**Haz los cambios necesarios en los ficheros de configuración** de Apache para que esta política tenga efecto.

* El fichero que contendrá las contraseñas de los usuarios deberá ser el siguiente: `/etc/apache2/contr_digest`
* El fichero de grupos de usuarios deberá ser el siguiente: `/etc/apache2/groups`

### Tercer ejercicio (Virtual Hosts)

Clona o descarga en el directorio `/home/administrador/git/` el [siguiente repositorio](https://github.com/designmodo/html-website-templates). Crea un `VirtualHost` para cada web o template que se encuentra en ese repo (son 4).

* Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8081` la Web: '*Animated Landing Page Website*'
* Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8082` la Web: '*One Page Portfolio Website*'
* Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8083` la Web: '*Horizontal Scroll One Page*'
* Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8084` la Web: '*Landing Page Website for App*'

### Cuarto ejercicio (Certificados para HTTPs)

Genera un certificado autofirmado indicando los datos siguientes:

* Pais: España
* Provincia: A Coruña
* Localidad: Santiago de Compostela
* Nombre de la organización: IES
* FQDN: localhost
* email: admin@localhost

Establece una forma de conexión por HTTPs por el puerto `443` que sirva los rescursos de ejercicio anterior, concretamente para la web *Animated Landing Page Website*. El funcionamiento debe ser el mismo realizando las peticiones por el puerto `8081` y a mayores, deben ser servidos los recursos por el puerto `443` con el protocolo https.

Debes almacenar tus certificados con la extensión `.crt` y las claves con extensión `.key` en este repositorio, en la ruta (relativa): `etc/ssl/certs/`

## Pre-requisitos

Como requisitos previos se asume que sabes virtualizar Ubuntu Server `16.05` y acceder a este sistema utilizando un terminal con una conexión SSH. Se asume que sabes configurar la red entre la máquina virtual y tu equipo para hacer posible dicha conexión.

* Conexión a una máquina remota por terminal ssh.
* Instalación de paquetes debian/ubuntu.
* Manejo de un editor de texto plano en terminal.
* Comandos básicos en linux.
* Copiar fichero entre máquinas por terminal.

## Lo que se pretende aprender de este ejercicio

* Instalación y gestión de un servidor Web Apache2
* Creación de `VirtualHosts`
* Servir recursos
* Crear alias y redirecciones
* Sincronización entre procesos

## Antes de ponerte a trabajar...

### Haz un fork del repositorio original

Haz un fork del repositorio original y **configúralo de forma privada** (la actividad propuesta es individual ;)
Habilita las issues y **otorga permisos de escritura al profesor** en tu repo. 

> **Muy importante**: el usuario del profesor en bitbucket se te indicará en clase. Asegúrate que es el correcto y que el profesor te ha facilitado (tiene varios).


### Clona el repositorio en tu máquina de trabajo

```
git clone <url de tu fork>
```

### Crea tu rama (personal) de trabajo o release branch

Crea tu propia rama de trabajo! Crea una nueva rama a partir de `master` que se llame como el nombre de tu usuario en el curso (este nombre de usuario se te facilitará en clase). Te recuerdo cómo:

```
git checkout -b <rb-usuario>
```

**Esta será tu *release branch* a partir de ahora.**

La evolución de tu solución final (si no estás trabajando en equipo) deberá estar apuntada por esta rama. Puedes utilizar todas las ramas que quieras, pero **no trabajes en la master** y asegúrate, si tienes otras ramas que forman parte de tu solución, de combinarlas con tu rama con el nombre de tu usuario.

**No modifiques** ningún fichero `README.md` ni `pom.xml`, ni ningún fichero de `src/test` en tu rama.


### Crea tu rama de equipo (solo si se te indica en clase)

Crea una rama para tu equipo! Si se te indica en clase que puedes trabajar en grupo, utiliza esta rama para integrar todo el trabajo tuyo y de tus compañeros. En este caso, la evolución de tu solución final (la tuya y la de tu equipo, será la misma), será la apuntada por esta rama.

### Revisa si se han producido actualizaciones en las especificaciones.

Cada vez que retomes tu trabajo asegúrate tener la última versión de las especificaciones. Para ello:

1. (*Sólo la primera vez*) Añade como repo remoto el repo del profesor desde el que has creado tu fork.

	`git remote add profesor <url-repoProfesor>`

2. (C*ada vez que retomes trabajo*) Revisa novedades y obtenlas del repo del profesor

	`git fetch profesor master`

3. (*Cada vez que haya novedades*) Mezcla estas novedades con tu *release branch*. Si has seguido las indicaciones de este README no deberían producirse conflictos. Si se produjesen adviértelo al profesor.

	```bash
	# Asegúrate primero de estar en tu release branch
	git checkout rb-usuario
	
	# Después mézclate en tu rama actual las novedades
	git merge profesor/master
	```

## Documenta tu trabajo

El repo debe contener una carpeta nombrada como `doc`. [Sigue las instrucciones](doc/README.md) de cómo documentar.

## Cuándo termines tu trabajo... o eso crees...

### Etiqueta tu versión

Cuando tengas un revisión de tu código que consideres estable, etiquétala de la forma que te indique el [mecanismo de versionado](doc/README.md). Modifica tambien el [changelog](doc/changelog.md) indicando las novedades de la versión.
Puedes hacer etiquetado de tu último commit de la siguiente manera:

```
# Si quieres hacer una etiqueta ligera (solo nombrar un commit
git tag <etiqueta>

# Si quieres hacer una etiqueta que contenga más información
git tag -a <etiqueta> -m 'El mensaje'
```

Si quieres poner una etiqueta a un commit anterior, pon su checksum al final de las instrucciones anteriores.

```
git tag <etiqueta> <checksum>
```

Recuerda enviar tus tags a tus repos remotos de la siguiente manera:

```
git push <remoto> <tag>
```

Consulta esta [fuente](https://git-scm.com/book/es/v2/Fundamentos-de-Git-Etiquetado) para más detalles.

## Estrategia de ramificación

Ten en cuenta que no todas las ramas serán facilitadas de inicio. Algunas se irán publicando, otras no.

Rama					| Uso
------------ 			| -------------
`master`	 			| Evolución del enunciado del ejercicio
`test`					| Evolución de la rama de tests. Ejercicios: Primero, segunto, tercero y cuarto
`test-repaso-ej5`		| Rama que contiene los tests además de los precedentes, continene el test de un Ejercicio Quinto que vale como repaso
`remote\usuario` 	    | Evolución de la solución de cada alumno
`remote\teamA..B..C`    | Evolución de la solución de cada equipo 
`solucionX`			    | Rama que representa una solución (puede derivar de master u otra rama)
`solucion`              | Rama solución Genérica Ejercicios: Primero, segunto, tercero y cuarto
`solucion-repaso-ej5`   | Rama que contiene la solución de además de los precedentes continene la solución de un Ejercicio Quinto que vale como repaso

### Changelog de enunciado:

Se irán etiquetando enunciados consolidados y entregados a alumnos. Se dará una explicación general de cada cambio:

Tag				| Descripción
------------ 	| -------------
`enum-v1`		| Enunciado inicial
`enum-v2`       | Enunciado repaso -> Añadido Ejercicio Quinto


### Snapshot actual del enunciado:

```Shell
.
├── README.md
├── curl
│   ├── e01.sh
│   └── resultados
├── etc
│   └── apache2
│       ├── apache2.conf
│       ├── ports.conf
│       └── sites-available
│           ├── site01.conf
│           ├── site02.conf
│           ├── site03.conf
│           └── site04.conf
├── home
│   └── administrador
│       ├── apuntes
│       │   └── file.pdf
│       └── git
│           └── webs
│               ├── Animated\ Landing\ Page\ Website\ Template
│               ├── Horizontal\ Scroll\ One\ Page\ Template\ Website
│               ├── Landing\ Page\ Website\ for\ App
│               ├── One\ Page\ Portfolio\ Website\ Template
│               ├── README.md
│               └── images
└── var
    └── www
        └── html
            ├── index.html
            ├── indice.html
            ├── personal
            │   ├── alumnos.html
            │   └── profesores.html
            └── privado
                ├── comun-alumnos
                ├── comun-profesores
                ├── maria.priv
                └── paco.priv
         
```

## Contribution guidelines

* Writing tests
* Code review
* Other guidelines

## Who do I talk to?

* Repo owner or admin
* Other community or team contact