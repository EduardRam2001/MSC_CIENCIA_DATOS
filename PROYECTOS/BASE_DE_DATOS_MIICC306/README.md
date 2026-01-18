# Bases de Datos (MIICC306)

Este directorio contiene el **proyecto desarrollado** en el curso **Bases de Datos**, como parte de la Maestría en Ciencia de la Computación con especialización en Ciencia de Datos.

El proyecto tuvo como objetivo el **diseño e implementación de un Data Warehouse**, aplicando conceptos de modelado dimensional y bases de datos relacionales.

## Descripción del proyecto

Para el desarrollo del proyecto se proporcionó un archivo:

- `data.xlsx`

Este archivo contenía la información base del proyecto, en la cual se identificó:
- Una **tabla de hechos**, denominada *Tutorías*
- Varias **tablas de dimensiones**, derivadas del resto de la información contenida en el archivo Excel

A partir de este dataset, se procedió a diseñar e implementar un **Data Warehouse** utilizando un **modelo estrella**.

## Diseño del Data Warehouse

El Data Warehouse fue implementado utilizando **MariaDB** como sistema gestor de bases de datos.

- Se diseñó un modelo estrella compuesto por:
  - Una tabla de hechos (*Tutorías*)
  - Múltiples tablas dimensionales
- El diseño del modelo se realizó a discreción del estudiante, definiendo:
  - Nombres de tablas
  - Nombres de campos
  - Tipos de datos
- Todas las decisiones de diseño se tomaron en base a la estructura y contenido del archivo `data.xlsx`

La **creación de las tablas** del Data Warehouse se realizó mediante el script:

- `script_creacion_tablas.sql`

El modelo dimensional puede observarse en la siguiente imagen:


<p align="center">
  <img src="../../IMAGENES/3.png" width="1200">
</p>




## Carga de datos

La inserción de los datos en las tablas del Data Warehouse se realizó **mediante scripts SQL**, cumpliendo con los requerimientos del proyecto.

- Se utilizaron sentencias `INSERT INTO` para la carga de datos
- Se emplearon consultas con `JOIN` para:
  - Relacionar tablas dimensionales
  - Asignar correctamente los identificadores (IDs) y códigos correspondientes
- El proceso aseguró la integridad referencial entre la tabla de hechos y las tablas de dimensiones

## Documentación del proyecto

Para una descripción más detallada del proceso completo del proyecto, incluyendo:
- Análisis del dataset
- Decisiones de diseño
- Desarrollo del modelo
- Scripts utilizados

se puede consultar el **documento PDF** incluido en este directorio.