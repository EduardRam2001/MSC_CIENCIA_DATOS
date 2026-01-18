# Introducción al Análisis de Datos (MIICC409)

Este directorio contiene la actividad desarrollada en el curso **Introducción al Análisis de Datos**, como parte de la Maestría en Ciencia de la Computación con especialización en Ciencia de Datos.

El trabajo realizado tuvo como objetivo simular un escenario real de **creación, carga y análisis de una base de datos**, utilizando herramientas ampliamente usadas en el análisis de datos.

## Descripción de la actividad

### Creación de la base de datos con Docker y PostgreSQL

Como primer paso, se levantó una base de datos **PostgreSQL** de forma local mediante el uso de **Docker**, lo que permitió simular un entorno de base de datos sin necesidad de una instalación directa en el sistema operativo.

El contenedor fue creado utilizando el siguiente comando:

```bash
docker run --name pgda -e POSTGRES_PASSWORD=manager -d -p 5432:5432 postgres
```

<p align="center">
  <img src="../../imagenes/1.png" width="700">
</p>

## Carga de la base de datos mediante DBeaver

Una vez creada la base de datos, se utilizó el software **DBeaver** para conectarse al motor **PostgreSQL** que se encontraba ejecutándose dentro del contenedor Docker.

A través de esta herramienta, se realizó la importación del archivo:

- `DBRental.zip`

Esta importación simuló la restauración de un **backup de una base de datos**, la cual contenía:

- Múltiples **tablas dimensionales**
- Una **tabla de hechos**

<p align="center">
  <img src="../../imagenes/2.png" width="600">
</p>


## Análisis descriptivo de los datos

Una vez cargada la base de datos y disponibles todas sus tablas, se procedió a realizar un **análisis descriptivo** mediante consultas SQL.

El análisis tuvo como finalidad explorar y comprender la información contenida en la base de datos, dejando constancia del trabajo realizado en el siguiente archivo:

- `tarea_1_analisis_descriptivo.sql`
- 
Dentro de este análisis se realizaron consultas orientadas a obtener información relevante, entre las cuales se incluyen:

- Número de clientes por ciudad  
- Total de películas disponibles en inventario  
- Duración promedio de las películas  
- Películas más rentadas  
- Renta de películas por mes y año  
- Promedio de días de alquiler por película  
- Análisis de la correlación entre la duración de las películas y el costo de renta  


