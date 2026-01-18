# Análisis de Patrones y Clustering en Hechos de Tránsito

## Descripción general
Este proyecto analiza hechos de tránsito en Guatemala utilizando técnicas de minería de datos y clustering.  
Se aplican:

- Reglas de asociación con Apriori
- Reglas de asociación con FP-Growth
- Clustering con K-Means

El objetivo es descubrir patrones relevantes y segmentar datos para entender mejor los hechos de tránsito y sugerir posibles intervenciones.

---

## Origen de los datos

Los datos provienen de dos fuentes oficiales del Instituto Nacional de Estadística (INE) de Guatemala:

1. **Datos 2009-2017:**  
   [https://www.ine.gob.gt/bases-de-datos/accidentes-de-transito/](https://www.ine.gob.gt/bases-de-datos/accidentes-de-transito/)

2. **Datos 2018-2024:**  
   [https://datos.ine.gob.gt/dataset/accidentes-de-transito-hechos](https://datos.ine.gob.gt/dataset/accidentes-de-transito-hechos)  

Estos archivos vienen en formatos Excel y SPSS (.sav). Para convertir los archivos SPSS a Excel se utilizó la herramienta:  
[https://secure.ncounter.de/spssconverter](https://secure.ncounter.de/spssconverter)

Los archivos generados se nombraron como:  **hechos-de-transito-ano-<año>.xlsx**

Todos los archivos se encuentran en la carpeta `DATA` del proyecto.

---

## Ruta de la data

Antes de ejecutar los scripts, asegúrate de que la variable `ruta` (definida en la **línea 22**) apunte a la ubicación donde se encuentran los archivos Excel.  
Cambia la ruta según corresponda a tu equipo:

```r
# Ejemplo de ruta (modificar según tu equipo)
ruta <- "C:\\Users\\hedua\\OneDrive\\Escritorio\\MAESTRIA\\4to Trimestre\\INTRO. MINERIA DE DATOS\\Proyecto_Introduccion_Mineria_de_Datos\\DATA\\"
```


---
## Librerías necesarias

Para ejecutar los scripts se utilizaron las siguientes librerías de R:

```r
library(readxl)    # Lectura de archivos Excel
library(arules)    # Reglas de asociación Apriori y  K-Means
library(fim4r)     # Reglas de asociación FP-Growth
library(ggplot2)   # Visualización de gráficos
library(ggalt)     # Para geom_encircle en gráficos
library(dplyr)     # Manipulación de datos  
```

Para instalar estas librerías, usar el comando:
```r
install.packages("nombre_libreria")
```

---

## Metodología general 
El desarrollo del proyecto se estructuró en las siguientes etapas:

- Carga y exploración de los archivos históricos de hechos de tránsito. 
- Limpieza y estandarización de columnas para garantizar compatibilidad entre años. 
- Unificación de los datasets en un solo dataframe. 
- Aplicación de reglas de asociación mediante Apriori y FP-Growth. 
- Aplicación de clustering con K-Means para segmentar los hechos de tránsito. 
- Análisis e interpretación de resultados a partir de los patrones encontrados.

---

## Resultados relevantes

### Patrón 1 con Apriori: Hechos de tránsito en horas pico en el departamento de Guatemala

El análisis de reglas de asociación permitió identificar un patrón relevante relacionado con los **hechos de tránsito durante las horas pico** en el departamento de Guatemala. Los resultados muestran que, en los horarios de **5:00 a 9:00 horas** y de **16:00 a 20:00 horas**, se concentra aproximadamente el **66% de los incidentes**, predominando los eventos de **colisión, choque, caída y vuelco**.Este comportamiento se presenta con mayor frecuencia entre los días **miércoles y viernes**, lo que sugiere una relación directa con el aumento del flujo vehicular asociado a jornadas laborales y actividades urbanas. Asimismo, se identificó que los **automóviles** son los vehículos más involucrados, representando alrededor del **31%** de los accidentes registrados en estos horarios.

Estos hallazgos son consistentes con los reportes del **Departamento de Tránsito de la Policía Nacional Civil (DT-PNC)**, los cuales indican que el **53% de los accidentes registrados en 2024** correspondieron a colisiones. Entre los principales factores de riesgo se destacan el **exceso de velocidad**, la **conducción imprudente**, la **fatiga**, la **distracción al volante** y las **condiciones ambientales adversas**, como baja visibilidad y presencia de obstáculos en la vía (Rodríguez, 2024).

<br>
<br>

### Patrón 2 (FP-Growth): Hechos de tránsito ocurridos en horario nocturno

Mediante la aplicación del algoritmo **FP-Growth**, se identificó un patrón asociado a los **hechos de tránsito ocurridos durante el horario nocturno**. Al filtrar exclusivamente los incidentes registrados en este período, se observó que aproximadamente el **64%** de los eventos corresponden a **colisión, choque, vuelco y caída**.Los vehículos mayormente involucrados en estos incidentes son **automóviles y camionetas**, los cuales representan cerca del **22%** del total de casos analizados. Asimismo, se identificó que un **26%** de los hechos se concentra entre los meses de **abril a agosto**, período que coincide con la **temporada de invierno**, caracterizada por condiciones climatológicas adversas y **baja visibilidad**.

De acuerdo con el **Departamento de Tránsito de la Policía Nacional Civil (DT-PNC)**, durante la noche las carreteras presentan un mayor nivel de riesgo, ya que, aunque el flujo vehicular disminuye, aumentan los accidentes asociados al **consumo de alcohol**, el **exceso de velocidad** y la **limitada visibilidad**. Estas condiciones, sumadas a la tendencia de conducir a mayor velocidad en horarios de bajo tráfico, incrementan significativamente la probabilidad de **percances viales** (Soy502, 2017).

<br>
<br>

### Cluster 1 Por medio de agrupamiento K-Means: 
Hechos de tránsito por modelo y marca del vehículo Usando el algoritmo de **agrupamiento K-Means**, se generó una segmentación basada en el **modelo** y la **marca del vehículo** involucrados en hechos de tránsito. El análisis revela que la **mayor densidad de incidentes** se concentra en vehículos fabricados entre **1995 y 2015**, lo que sugiere que muchas de estas unidades continúan activas en circulación y, por tanto, expuestas a riesgos viales. Se observó que marcas de automóviles ampliamente presentes en el parque vehicular, como **Chevrolet, Toyota, Nissan, Hyundai y Ford**, tienden a agruparse en clústeres con alta frecuencia de eventos, lo cual puede atribuirse a su alta proporción de uso a nivel nacional. Asimismo, se identificó una **alta densidad de hechos de tránsito asociados a motocicletas**, destacando marcas como **Bajaj, Italika, Yamaha, Suzuki, Honda y TVS Apache**, concentradas principalmente en modelos fabricados entre **2005 y 2020**. Esto refleja su fuerte presencia en el parque vehicular actual y su elevada exposición al riesgo, especialmente en entornos urbanos y de alta movilidad.

<p align="center">
  <img src="../../../IMAGENES/5.png" width="500">
</p>

### Análisis temporal y propuestas de intervención
 De acuerdo con la información analizada, se identificó un **incremento significativo de accidentes durante la temporada de lluvias**. Según reportes del Departamento de Tránsito de la Policía Nacional Civil (DT-PNC), durante el invierno los accidentes aumentan aproximadamente un **27%**, lo que evidencia la necesidad de reforzar las medidas preventivas en esta época. A partir de estos resultados, se plantea el fortalecimiento del **Plan Invierno Seguro**, complementado con acciones como: 
- Clasificación de zonas críticas con alta incidencia de accidentes. 
- Mantenimiento preventivo de carreteras e infraestructura vial. 
- Inspecciones vehiculares enfocadas en frenos, llantas, luces y suspensión. 
- Programas de capacitación y concientización para conductores y motociclistas. 
- Operativos estratégicos coordinados con DT-PNC, PROVIAL, PMT y autoridades locales.
  
Estas acciones son viables al apoyarse en planes existentes y en la coordinación interinstitucional, permitiendo reducir la siniestralidad vial durante la temporada de invierno.


> Para un análisis más detallado y la descripción completa de todos los patrones identificados, consultar el **documento PDF** incluido en este repositorio.


---
## Requisitos técnicos

- R versión 4.3.2
- Carpeta `DATA` con los archivos en formato Excel.
- Librerías instaladas según lo indicado.