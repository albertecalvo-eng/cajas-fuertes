# README

- [1. Para qué es este repo?](#1-para-qué-es-este-repo)
- [2. Pre-requisitos](#2-pre-requisitos)
- [3. Lo que se pretende aprender de este ejercicio](#3-lo-que-se-pretende-aprender-de-este-ejercicio)
  - [3.1 Monta tu entorno de desarrollo](#31-monta-tu-entorno-de-desarrollo)
- [4. Especificación de los ejercicios](#4-especificación-de-los-ejercicios)
  - [4.1 Primer ejercicio (Configuración de un servidor Web)](#41-primer-ejercicio-configuración-de-un-servidor-web)
  - [4.2 Segundo ejercicio (Control de acceso)](#42-segundo-ejercicio-control-de-acceso)
  - [4.3 Tercer ejercicio (Virtual Hosts)](#43-tercer-ejercicio-virtual-hosts)
  - [4.4 Cuarto ejercicio (Certificados para HTTPs)](#44-cuarto-ejercicio-certificados-para-https)
- [5. Antes de ponerte a trabajar](#5-antes-de-ponerte-a-trabajar)
  - [5.1 Haz un fork del repositorio original](#51-haz-un-fork-del-repositorio-original)
  - [5.2. Otorga el Rol que permita el acceso y escritura al profesor](#52-otorga-el-rol-que-permita-el-acceso-y-escritura-al-profesor)
  - [5.3. Clona el repositorio en tu máquina de trabajo](#53-clona-el-repositorio-en-tu-máquina-de-trabajo)
  - [5.4. Crea tu rama (personal) de trabajo o release branch](#54-crea-tu-rama-personal-de-trabajo-o-release-branch)
  - [5.5. Crea tu rama de equipo (solo si se te indica en clase)](#55-crea-tu-rama-de-equipo-solo-si-se-te-indica-en-clase)
- [6. Configura la forja que utilicemos para que tu *release branch* sea la rama principal](#6-configura-la-forja-que-utilicemos-para-que-tu-release-branch-sea-la-rama-principal)
- [7. Revisa periódicamente si se han producido actualizaciones en las especificaciones](#7-revisa-periódicamente-si-se-han-producido-actualizaciones-en-las-especificaciones)
- [8. Documenta tu trabajo](#8-documenta-tu-trabajo)
- [9. Cuándo termines tu trabajo... o eso crees](#9-cuándo-termines-tu-trabajo-o-eso-crees)
  - [9.1. Mantén el changelog](#91-mantén-el-changelog)
  - [9.2. Etiqueta tu versión](#92-etiqueta-tu-versión)
- [10. Estrategia de ramificación](#10-estrategia-de-ramificación)
  - [Snapshot actual del enunciado](#snapshot-actual-del-enunciado)
  - [10.2. Guía de Contribution](#102-guía-de-contribution)
  - [10.3. Who do I talk to?](#103-who-do-i-talk-to)

## 1. Para qué es este repo?

Este repo describe una serie de especificaciones para la administración y configuración de un servidor Apache y los recursos que éste debe servir.

## 2. Pre-requisitos

Como requisitos previos se asume que sabes virtualizar Ubuntu Server `16.05`, superior o similar y acceder a este sistema utilizando un terminal con una conexión SSH. Se asume que sabes configurar la red entre la máquina virtual y tu equipo para hacer posible dicha conexión.

- Conexión a una máquina remota por terminal ssh.
- Instalación de paquetes debian/ubuntu.
- Manejo de un editor de texto plano en terminal.
- Comandos básicos en linux.
- Copiar fichero entre máquinas por terminal.

## 3. Lo que se pretende aprender de este ejercicio

- Instalación y gestión de un servidor Web Apache2
- Creación de `VirtualHosts`
- Servir recursos
- Crear alias y redirecciones
- Sincronización entre procesos
- Creación de imágenes con docker
- Manejo de contenedores
- Montaje de volúmenes

### 3.1 Monta tu entorno de desarrollo

Puedes utizar el editor de texto para editar los ficheros de texto que más te convenga

Pero será indispensable que tengas instalado en tu estación de trabajo (tu equipo anfitrión):

- Git
- Proveedor de virtualización (Utilizaremos Virtual Box)
- Docker instalado nativamente o Docker Desktop si es tu preferencia y ya dominas una instalación nativa de docker daemon.
- VSCode u otro IDE que domines (te daré soporte para VSCode durante el curso)
- Recibirás recomendaciones de extensiones de VSCode en .vscode\extensions.json
- WSL (Solo si trabajas en Windows y no te apetezca virtualizar un Ubuntu p.e.)

## 4. Especificación de los ejercicios

Instala un servidor Apache2 en una máquina virtual Ubuntu Server `16.05` o distribución alternativa, o preferentemente crea una imagen docker de él. Utiliza los ficheros de este repo que necesites según especificaciones. Mantén los ficheros o artefactos generados conforme los vayas creando/modificando en este repo para que sea posible su comprobación.

### 4.1 Primer ejercicio (Configuración de un servidor Web)

Asegúrate que tienes cargado el fichero `apache2.conf` y `ports.conf` del repo en el entorno donde ejecutes apache2. Asegúrate que no tienes ningún `VirtualHost` habilitado, borrando todas las entradas de configuración de `etc/apache2/sites-avaliable`.

En el directorio `var/www/html`, tienes unos archivos que apache deberá servir:

```bash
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

- Configura Apache2 para que sirva estos ficheros. Comprueba que funciona correctamente abriendo el navegador desde tu máquina cliente y establece conexiones con cada uno de los arquivos (`http://<IP_MAQ_VIRT>/<nombreArchivo>`). Prueba también a acceder a la IP del servidor sin indicar ningún arquivo (`http://<IP_MAQ_VIRT>/`).

- Haz las modificaciones adecuadas para que se sirva por defecto el archivo `indice.html` en lugar de `index.html`

- Haz las modificaciones que sean necesarias para que en el directorio personal no se muestre el listado de archivos cuando se pide la raíz del mismo.

- Modifica el mensaje para el código de error `404` y que textualmente indique esta frase `The resource you requested is not found`.

- Copia el directorio `home/administrador/apuntes` en el `home` de un usuario administrador que deberás crear. Crea un alias para que este directorio sea accesible desde `http://<IP_MAQ_VIRT>/apuntes`.

- Crea una redirección, de modo que cuando se haga una petición a `http://<IP_MAQ_VIRT>/portal`, se redirija a la pájina `http://www.educacionyfp.gob.es/portada.html`

- Modifica el puerto en el que escuchará el servidor Apache a `8080`

- Realiza las peticiones con `curl` con las que hayas realizado tus comprobaciónes que se indican en el fichero `curl/e01.sh`. Debes sustituir las líneas `TODO` por la instrucción adecuada.

### 4.2 Segundo ejercicio (Control de acceso)

En el directorio `var/www/html`, se han añadido una nueva carpeta privada donde los recursos serán servidos de acuerdo a una política de accesos:

- María, es profesora y su username es `maria`.
- Paco, es alumno y su username es `paco`.
- Paco está incluído en el grupo de `alumnos`. María en el de `profesores`.
- María y ningún otro debe acceder al recurso: `privado/maria.priv`.
- Paco y ningún otro debe acceder al recurso: `privado/paco.priv`.
- Alumnos y profesores podrán acceder a los recursos en: `privado/comun-alumnos/`.
- Exclusivamente los profesores podrán acceder a los recursos en: `privado/comun-profesores/`.
- El dominio de autenticación será `ies.net`.

La autenticación será Digest para cualquier usuario. Las credenciales serán el para María y Paco: `mar1a` y `pac0` respectivamente.

**Haz los cambios necesarios en los ficheros de configuración** de Apache para que esta política tenga efecto.

- El fichero que contendrá las contraseñas de los usuarios deberá ser el siguiente: `/etc/apache2/contr_digest`
- El fichero de grupos de usuarios deberá ser el siguiente: `/etc/apache2/groups`

### 4.3 Tercer ejercicio (Virtual Hosts)

Clona o descarga en el directorio `/home/administrador/git/` el [siguiente repositorio](https://github.com/designmodo/html-website-templates). Crea un `VirtualHost` para cada web o template que se encuentra en ese repo (son 4).

- Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8081` la Web: '*Animated Landing Page Website*'
- Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8082` la Web: '*One Page Portfolio Website*'
- Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8083` la Web: '*Horizontal Scroll One Page*'
- Desde cualquier interfaz el servidor apache debe responder a cualquier petición recibida por el puerto `8084` la Web: '*Landing Page Website for App*'

### 4.4 Cuarto ejercicio (Certificados para HTTPs)

Genera un certificado autofirmado indicando los datos siguientes:

- Pais: España
- Provincia: A Coruña
- Localidad: Santiago de Compostela
- Nombre de la organización: IES
- FQDN: localhost
- email: admin@localhost

Establece una forma de conexión por HTTPs por el puerto `443` que sirva los rescursos de ejercicio anterior, concretamente para la web *Animated Landing Page Website*. El funcionamiento debe ser el mismo realizando las peticiones por el puerto `8081` y a mayores, deben ser servidos los recursos por el puerto `443` con el protocolo https.

Debes almacenar tus certificados con la extensión `.crt` y las claves con extensión `.key` en este repositorio, en la ruta (relativa): `etc/ssl/certs/`

## 5. Antes de ponerte a trabajar

Ten en cuenta que la entrega de tu actividad práctica (cualquiera de estos ejercicios) será continua y desde el primer momento.

Antes de ponerte a trabajar, asegúrate que completas todos los pasos de esta guía. Como describiré acontinuación, Realizarás tu primer commit con un texto algo así como `Listo para empezar!` y nos aseguraremos de tú y yo (profesor) podemos sincronizar nuestros trabajos. Por tu parte, evolucionar los ejercicios. Por la mía, revisarlos y quizá hacerte alguna sugerencia en forma de *Pull request* o *Merge Request*.

**Si tienes alguna duda sobre el código NO será necesario que lo copies y lo pegues en ningún lado** (como el foro de dudas por ejemplo). Si esto sucediese, con tal de que te preocupes que cada vez que interrumpas tu trabajo, hagas `commit` y `push`, yo ya podré ver tu código. Con tal de que me referencies en la exposición de la duda la rama o el `sha` de tu commit donde tengas tu problema, será suficiente.

### 5.1 Haz un fork del repositorio original

Haz un fork del repositorio original. Y atención, y esto es **MUY importante: No cambies el nombre del repo al hacer Fork**. Déjalo tal cual se ha llamado el repo original (desde el que estás haciendo *Fork*). Esto es importante para la correcta sincronización conmigo (utilizo herramientas que asumen que el nombre del repo y por tanto la URL es la misma que el original).

Esto creará una réplica del repo que te comparto en tu espacio personal (como proyecto personal y en tu propio *namespace*). Por defecto, te aparecerá **configurado de forma privada** (la actividad propuesta es individual ;))

Podrás advertir que es privado porque te saldrá un candado. Nota que el repositorio es de tu propiedad e incluso puedes administrarlo (en Settings).

Es importante que sepas distinguir entre mi repo y el tuyo a través de la URL con la que te lo clonarás. Por ejemplo:

```txt
# Con esta URI sanbrás que es el MÍO (profesor) por que después del puerto sale el nombre del grupo
ssh://git@gitlab.iessanclemente.net:60600/NAME_GROUP/edu-php-introphp.git

# Con esta URI sanbrás que es el TUYO (estudiante) por que después del puerto sale tu username
ssh://git@gitlab.iessanclemente.net:60600/aXXnombreA1A2/edu-php-introphp.git
```

### 5.2. Otorga el Rol que permita el acceso y escritura al profesor

Tu Fork o repo que te has replicado es privado y sólo tú podrás acceder a él. Para poder sincronizarte conmigo deberás agregarme como miembro de tu repo.

> **Muy importante**: el usuario del profesor se te indicará durante el curso.

En las opciones del repositorio hay opciones para manejar miembros del repo. No quiero decir exactamente su ubicación porque diferentes plataformas de forja (GitLab, GitHub, Bitbucket) tienen esta característica y estará ubicada en lugares diferentes. Búscala!

El rol que me debes de dar es el que permita la lectura (`READ`) y escritura (`WRITE`) en tu repo. Por ejemplo, en GitLab se nombra este acceso con el rol: `Developer`.

### 5.3. Clona el repositorio en tu máquina de trabajo

Ahora que ya tienes tu repo listo y para ponerte a desarrollar debes clonarlo en tu equipo. Tienes diferentes formas de autenticarte. Revisa esta documentación: [*Git en el Servidor - Los Protocolos*](https://git-scm.com/book/es/v2/Git-en-el-Servidor-Los-Protocolos) para ver las diferentes opciones que tienes.

Aquí fundamentalmente trabajaremos con dos opciones `HTTP` y `SSH`. Te recomiendo que sepas utilizar esta última `ssh://` por tratarse de la que más seguridad nos va a ofecer.

El comando que necesitarás es el siguiente, empleando una u otra URI en función del protocolo que elijas para la autenticación.

```bash
git clone <uri de tu fork>
```

### 5.4. Crea tu rama (personal) de trabajo o release branch

Crea tu propia rama de trabajo! Crea una nueva rama a partir de `main` que se llame como se te indicará en el curso, por defecto, a no ser que se te indique lo contrario tendrá el siguiente formato:

```bash
git checkout -b rb/nombreApellido/develop
```

**Esta será tu *release branch* a partir de ahora.**

La evolución de tu solución final (si no estás trabajando en equipo) deberá estar apuntada por esta rama. Puedes utilizar todas las ramas que quieras, pero **no trabajes en la main** y asegúrate, si tienes otras ramas que forman parte de tu solución, de combinarlas con tu rama de *release branch* que se te indicará durante el curso.

**No modifiques** ningún fichero `README.md`. Estos ficheros están reservados para especificaciones. Si los modificas, quizá luego te sea más complicado integrarte nuevas versiones del profesor cuando actualice las especificaciones o se corrijas erratas.

**Ten cuidado con modificar ficheros que no deseas o no debes modificar**. En ocasiones si cambiamos por ejemplo la codificación de los ficheros (porque estemos trabajando en Windows en lugar de en Linux y con un editor no preparado) quizá alteres el contenido de los ficheros sin pretenderlo. Revisa al hacer tus commits que no modificas nada que no quieras modificar.

### 5.5. Crea tu rama de equipo (solo si se te indica en clase)

Crea una rama para tu equipo! Si se te indica en clase que puedes trabajar en grupo, utiliza esta rama para integrar todo el trabajo tuyo y de tus compañeros. En este caso, la evolución de tu solución final (la tuya y la de tu equipo, será la misma), será la apuntada por esta rama.

## 6. Configura la forja que utilicemos para que tu *release branch* sea la rama principal

En las aplicaciones de forja, generalmente cuando accedes al repositorio podrás ver la estructura de directorios y ficheros que contiene. Las estructura y/o ficheros puede variar en función de la rama que tengas seleccionada. Por lo general, esta rama seleccionada se le llama la rama principal, y por defecto siempre será `main`.

Por comodidad, es mejor que selecciones tu rama principal como la rama de tu `release branch`. De esta forma, cuando accedas al repositorio, verás los últimos cambios que has hecho en esta rama de trabajo.

En las preferencias de la aplicación de forja busca la opción para cambiar la rama principal de tu repo.

## 7. Revisa periódicamente si se han producido actualizaciones en las especificaciones

Cada vez que retomes tu trabajo asegúrate tener la última versión de las especificaciones. Para ello:

1. (**Sólo la primera vez**) Añade como repo remoto el repo del profesor desde el que has creado tu fork.

    `git remote add profesor <url-repoProfesor>`

2. (**Cada vez que retomes trabajo**) Revisa novedades y obtenlas del repo del profesor

    `git fetch profesor main`

3. (**Cada vez que haya novedades**) Mezcla estas novedades con tu *release branch*. Si has seguido las indicaciones de este README no deberían producirse conflictos. Si se produjesen adviértelo al profesor.

```bash
    # Asegúrate primero de estar en tu release branch
    git checkout rb/nombreApellido/develop
    
    # Después mézclate en tu rama actual las novedades
    git merge profesor/main
```

## 8. Documenta tu trabajo

En ocasiones puedo pedir que se documente algo o que se realice una memoria de la actividad. De ser así, no se hará nunca en PDF y mucho menos con herramientas ofimática como Word o Writter. De ser necesario **lo harás en texto plano y con la sintaxis [Markdown](https://www.markdownguide.org/basic-syntax/)**, que es la misma con la que se describe este guión.

Para la documentación, el repo debe contener una carpeta nombrada como `doc`. [Consulta las instrucciones](doc/README.md) de cómo documentar.

## 9. Cuándo termines tu trabajo... o eso crees

### 9.1. Mantén el changelog

Mantener un changelog es importantísimo porque es un fichero que detalla cómo va evolucionando tu proyecto, o tu solución en este caso a la actividad.

Conoce bien la forma de mantener un [*changelog*](./Changelog.md) estudiando con detenimiento este recurso: [keepachangelog](https://keepachangelog.com/es-ES/1.0.0/)

### 9.2. Etiqueta tu versión

Cuando tengas un revisión de tu código que consideres estable, etiquétala de la forma que te indique el [mecanismo de versionado](doc/README.md). Modifica tambien el [changelog](./Changelog.md) indicando las novedades de la versión.

Puedes hacer etiquetado de tu último commit de la siguiente manera:

```bash
# Si quieres hacer una etiqueta ligera (solo nombrar un commit
git tag <etiqueta>

# Si quieres hacer una etiqueta que contenga más información
git tag -a <etiqueta> -m 'El mensaje'
```

Si quieres poner una etiqueta a un commit anterior, pon su checksum al final de las instrucciones anteriores.

Recuerda enviar tus tags a tus repos remotos de la siguiente manera:

```bash
git push <remoto> <tag>
```

Consulta esta [fuente](https://git-scm.com/book/es/v2/Fundamentos-de-Git-Etiquetado) para más detalles.

## 10. Estrategia de ramificación

Cuando se hace una modificación en la rama master (enunciado), normalmente se debe hacer un merge de esta rama en el resto.

Rama                    | Uso
------------            | -------------
`main`                  | Evolución del **enunciado del ejercicio**
`rb/*/develop`          | Evolución de la solución de cada alumno
`solucion/`             | Prefijo de ramas que representarán soluciones
`test/`                 | Prefijo de ramas de test

### Snapshot actual del enunciado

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

### 10.2. Guía de Contribution

- Escribe test
- Revisa el código
- Sugiere actividades

### 10.3. Who do I talk to?

Siguiendo este orden de preferencia:

- Issue Tracking
- Plataforma del curso
- Por [email](agrasar@iessanclemente.net) (en ultimísima instancia si no tienes acceso a las 2 alternativas anteriores)
