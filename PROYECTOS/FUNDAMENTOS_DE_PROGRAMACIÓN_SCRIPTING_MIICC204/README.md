# Fundamentos de Programación y Scripting (MIICC204)

Este directorio contiene el **proyecto desarrollado** en el curso **Fundamentos de Programación y Scripting**, correspondiente a la **Maestría en Ingeniería para la Industria con especialización en Ciencias de la Computación**, impartida por la **Universidad de San Carlos de Guatemala**.

El proyecto consistió en realizar un **análisis exploratorio y descriptivo de datos** utilizando el lenguaje **R**, con el objetivo de identificar **patrones, comportamientos y tendencias** a partir de múltiples datasets relacionados con **restaurantes, clientes, órdenes y consumo**.

## Información general

- **Lenguaje utilizado:** R  
- **Entorno de trabajo:** R / RStudio  
- **Tipo de proyecto:** Análisis de datos (sin despliegue productivo)  
- **Enfoque:** Manipulación, transformación y visualización de datos  

Todo el desarrollo del proyecto se realizó **exclusivamente en R**.

## Descripción del dataset

El análisis se basó en varios archivos en formato **CSV**, los cuales representan información relacionada con un sistema de restaurantes, incluyendo:

- Ciudades
- Tipos de comida
- Comidas
- Restaurantes
- Tipos de restaurantes
- Tipos de servicio
- Membresías
- Órdenes
- Detalles de pedidos
- Totales mensuales de miembros


## Metodología de trabajo

El proyecto se desarrolló en varias etapas claramente definidas:

El desarrollo del proyecto se realizó en las siguientes etapas:

- **Carga y exploración de datos**, revisando la estructura y contenido de los archivos CSV.
- **Transformación de datos**, utilizando funciones como:
  - `mutate()`
  - `factor()`
  - `group_by()`
  - `summarise()`
- **Relación e integración de datasets**, mediante el uso de **joins**, para unificar la información proveniente de distintas fuentes.
- **Visualización de datos**, con el fin de analizar distribuciones y comportamientos, se utilizaron gráficos para apoyar el análisis, tales como: Gráficos de puntos, 
    Gráficos de barras, Histogramas y Gráficos con facetas por ciudad
- **Análisis descriptivo**, una vez que los datos fueron limpiados e integrados, Como parte final del proyecto, se realizó un análisis estadístico adicional, incluyendo: Distribución de órdenes por miembro, Identificación de clientes con mayor actividad, Comparación de gasto y número de órdenes por género, Análisis de gasto por ciudad y género y Evaluación del comportamiento mensual de órdenes y gasto




## Conclusiones generales

- El lenguaje **R** permitió realizar un análisis completo y estructurado de múltiples datasets relacionados.
- El uso de **joins** fue clave para integrar información dispersa.
- Se identificaron patrones claros de consumo por ciudad, restaurante y tipo de cliente.
- El comportamiento de gasto entre géneros resultó ser muy similar en términos generales.
- Existen clientes con alta frecuencia de pedidos que podrían ser objetivos para estrategias de fidelización.
- El proyecto demostró la utilidad del análisis de datos para comprender el comportamiento del consumidor en el sector de restaurantes.
