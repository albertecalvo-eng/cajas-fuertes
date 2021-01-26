# Documenta tu trabajo

Debes documentar en el fichero [doc/Work.md](Work.md). En este fichero realizarás una memoria de lo que has hecho. **NO documentes la solución al problema sino el proceso que has seguido para alcanzarla**.

## Instrucciones sobre cómo documentar

Para documentar tu código debes contemplar los siguientes aspectos:

La primera consideración es que **NO debes editar ningún fichero de README.md para tu propia documentación**. Si quieres corregir algún error ortográfico o de cualquier tipo, realízalo a través de un *pull request*.

### Sobre la carpeta `doc/`

Incluye en esta carpeta documentación a mayores.

Escríbela en formato [Markdown](https://es.wikipedia.org/wiki/Markdown), y si van adjuntos más archivos como PDFs, trata de indexar estos desde los recursos de markdown explicando por qué los incluyes.

Ten cuidado con introducir documentación demasiado pesada y utiliza la carpeta `doc/img/` exclusivamente para imágenes

### Sobre la carpeta `doc/img/`

Situa en esta carpeta todas las imágenes a las que haga referencia la documentación.

**IMPORTANTE**: Procura utilizar `PNG` como formato de imagen y que éstas no ocupen demasiado espacio (menos de `Mb` a poder ser).

## Mecanismo de versionado

Cuando tengas un revisión de tu código que consideres estable, etiquétala de la siguiente manera según trabajes o no en equipo. La `rv` inicial significa *release version*. 

> `rv1.y.z-usuario` o `rv1.y.z-equipo`

* Donde `y`, es un número que incrementarás empezando por el 0, cuando realices cambios en tu programa que se puedan apreciar desde la interfaz gráfica (aspectos funcionales)
* Donde `z`, es un número que incrementarás empezando por el 0, cuando realices correcciones en tu programa o refactorizaciones. (aspectos NO funcionales)
* Donde `usuario`, es el indentificador que se te ha proporcicionado en clase. O bien, si trabajas formando un equipo con más compañeros, `equipo` será el nombre del grupo acordado en clase con el profesor.

**Es muy importante que sigas este patrón por los mecanismos de automatización**.

**Importante:** Sé estricto y preciso formando la cadena de la versión. Utiliza caracteres [ASCII](https://es.wikipedia.org/wiki/ASCII) (sin acentos). Pon tu nombre con la primera letra en minúscula siguiendo el resto con el estilo [lowerCamelCase](https://es.wikipedia.org/wiki/CamelCase). Recuerda que esto es importante porque pueden existir mecanismos de automatización de revisión de ejercicios.

```Shell
# Ejemplo
git tag rv1.0.0-juanCarlosDeBorbon
```

### Recuerda documentar cada versión en el changelog

Edita el fichero [changelog.md](changelog.md) cada vez que etiquetes explicando qué cambiaste: