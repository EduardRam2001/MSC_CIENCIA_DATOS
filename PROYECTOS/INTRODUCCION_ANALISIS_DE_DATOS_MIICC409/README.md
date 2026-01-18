# Introducción al Análisis de Datos – MIICC409

## Proyecto Final: Análisis de Transporte Aéreo en Estados Unidos (2013–2023)

---

## Objetivo general

Evaluar la aplicación efectiva del contenido del curso **Introducción al Análisis de Datos** y de la metodología **CRISP-DM**, mediante la construcción de una solución analítica completa utilizando datos reales de transporte aéreo de Estados Unidos, abarcando desde la extracción y transformación de datos hasta la visualización final en un dashboard.

---

## Origen de los datos

Los datos utilizados en este proyecto provienen del **Bureau of Transportation Statistics (BTS)** de Estados Unidos, específicamente del portal TranStats:

* Fuente oficial:
  [https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr](https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ&QO_fu146_anzr=b0-gvzr)

* Período analizado: **2013 – 2023**

Los archivos fueron descargados en formato **CSV**, seleccionando únicamente las columnas necesarias para la construcción de la **tabla de hechos** y las **tablas de dimensiones** del modelo analítico.

---

## Descripción general del proyecto

Este proyecto consiste en la construcción de un **Data Warehouse** en la nube, implementado sobre **AWS** utilizando **PostgreSQL**, siguiendo un **modelo estrella**.
Se desarrolló un **pipeline de datos completo**, que incluye:

* Extracción de datos desde archivos CSV
* Transformación de datos mediante scripts en Python
* Carga de información a una base de datos PostgreSQL
* Creación de vistas limpias para consumo analítico
* Alimentación de un dashboard final para análisis y visualización

---

## Arquitectura del pipeline de datos

El pipeline implementado sigue el siguiente flujo:

1. **Archivos CSV locales**

   * Contienen los datos originales descargados del portal TranStats.

2. **Transformación con Python**

   * Limpieza de datos
   * Estandarización de campos
   * Eliminación de valores nulos y registros inconsistentes

3. **Zona Staging (PostgreSQL)**

   * Carga temporal de los datos transformados para la tabla de hechos.

4. **Ejecución de scripts SQL desde Python**

   * Inserción de datos en la zona de resultados.
   * Aplicación de reglas adicionales de limpieza y normalización.

5. **Zona de Resultados (Data Warehouse)**

   * Base de datos limpia y estructurada bajo modelo estrella.
   * Creación de vistas mediante `JOIN` entre tabla de hechos y dimensiones.

6. **Dashboard final**

   * Consumo de las vistas limpias para análisis y visualización.

<p align="center">
  <img src="../../IMAGENES/9.png" width="800">
</p>


---

## Modelo de datos

El Data Warehouse fue diseñado utilizando un **modelo estrella**, implementado en PostgreSQL sobre AWS.
Este modelo permite un análisis eficiente y estructurado de los datos de transporte aéreo.

* **Tabla de hechos:**

  * Contiene los registros principales de vuelos, retrasos, cancelaciones y métricas asociadas.

* **Tablas de dimensiones:**

  * Dimensión tiempo
  * Dimensión aerolínea
  * Dimensión aeropuerto
  * Dimensión ubicación
  * Otras dimensiones relevantes según el análisis

<p align="center">
  <img src="../../IMAGENES/8.png" width="800">
</p>

---

## Procesos ETL desarrollados

Se desarrollaron **tres ETL principales en Python**:

### 1. ETL de dimensiones

* Script: `ETL-Load-DimTables.py`
* Extrae los archivos CSV de dimensiones.
* Realiza limpieza y transformación.
* Carga directamente las dimensiones a la zona de resultados en PostgreSQL.

### 2. ETL de tabla de hechos

* Script: `ETL-Load-FactTable.py`
* Carga los archivos CSV de hechos.
* Inserta los datos primero en la zona *staging*.
* Ejecuta scripts SQL para trasladar la información a la zona de resultados.
* Alimenta cuatro tablas de hechos, separadas por año.

### 3. Creación de vistas analíticas

* Se generan vistas que realizan `JOIN` entre la tabla de hechos y las dimensiones.
* Se eliminan valores nulos y registros inconsistentes.
* Estas vistas son las que alimentan directamente el dashboard.

---

## Estructura de carpetas para la carga de datos

Para ejecutar correctamente los ETL, la estructura de archivos debe ser la siguiente:

* **Dimensiones:**

  * Carpeta: `insumos_dimensiones`
  * Archivos CSV con nombre iniciando en mayúscula, según la dimensión correspondiente.

* **Tabla de hechos:**

  * Carpeta: `insumos_tabla_hecho/carga`
  * Archivos CSV organizados por año.

---

## Dashboard final

Como resultado del pipeline y del modelo analítico, se construyó un **dashboard** que permite:

* Analizar el comportamiento del transporte aéreo por año
* Evaluar retrasos, cancelaciones y volumen de vuelos
* Explorar métricas clave mediante visualizaciones interactivas

<p align="center">
  <img src="../../IMAGENES/10.png" width="800">
</p>


---
## Volumen de datos

El conjunto de datos utilizado en este proyecto contiene aproximadamente **60 millones de registros**, correspondientes a información histórica de vuelos comerciales en Estados Unidos para el período **2013–2023**.
Este volumen de información requirió el uso de una arquitectura basada en base de datos relacional en la nube, así como procesos ETL optimizados para garantizar un manejo eficiente, consistente y escalable de los datos.

---

## Tecnologías utilizadas

* **Lenguaje:** Python
* **Base de datos:** PostgreSQL
* **Infraestructura:** AWS
* **Modelo de datos:** Modelo estrella
* **Metodología:** CRISP-DM

---

## Documentación adicional

Para una explicación más detallada del proceso completo, incluyendo decisiones de diseño, transformaciones y análisis, se puede consultar el siguiente documento:

📄 **Proyecto_Final_MIICC409_Grupo5.pdf**

---

## Notas finales

Este proyecto integra conceptos de análisis de datos, modelado dimensional, ETL y visualización, demostrando la aplicación práctica de los contenidos del curso **Introducción al Análisis de Datos (MIICC409)** sobre un conjunto de datos reales y de gran volumen.
