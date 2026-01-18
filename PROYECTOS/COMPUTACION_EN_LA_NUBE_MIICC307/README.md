# Computación en la Nube (MIICC307)

Este directorio contiene el **proyecto teórico desarrollado** en el curso **Computación en la Nube**, como parte de la **Maestría en Ciencia de la Computación con especialización en Ciencia de Datos**.

El proyecto consistió en el **análisis de una problemática real** y la **propuesta de una solución basada en servicios de computación en la nube**, sin implementación práctica de código.

## Descripción del problema

La situación analizada corresponde a la **Cooperativa Financiera FINCA Honduras**, una institución financiera no bancaria regulada por la Comisión Nacional de Banca y Seguros (CNBS), con operaciones desde el año 2008 y una red de **14 agencias** distribuidas en zonas urbanas y rurales, con sede central en Tegucigalpa.

La cooperativa ofrece servicios como:
- Banca comunal
- Créditos grupales e individuales
- Cuentas de ahorro
- Depósitos a plazo fijo
- Seguros

Atiende a aproximadamente **35,000 clientes**, principalmente emprendedores y pequeñas organizaciones, desempeñando un rol importante en la **inclusión financiera** de sectores de bajos ingresos.

## Análisis de la situación actual

A pesar de su crecimiento, la cooperativa presenta diversas limitaciones:

- Restricción en el acceso digital para los clientes
- Alta dependencia de procesos manuales
- Capacidad tecnológica limitada
- Baja automatización de transacciones
- Dificultad en la gestión de clientes individuales no registrados
- Limitaciones en la atención a clientes organizacionales

Se estima que **más del 70% de las transacciones podrían ser automatizadas** con una infraestructura tecnológica adecuada.

## Infraestructura actual

La infraestructura tecnológica actual está basada en un modelo **on-site cliente-servidor**, cuyo componente principal es un **servidor IBM AS400**, encargado de gestionar:

- Base de datos principal (DB FINCA HN)
- Información de clientes, cuentas y transacciones
- Replicación hacia bases auxiliares en MySQL

Adicionalmente, se cuenta con:
- Sistema interno ODA para consultas
- Sitio web informativo sin funcionalidades transaccionales
- Conectividad directa de las 14 agencias al servidor central

Esta infraestructura presenta limitaciones importantes en **escalabilidad, flexibilidad, integración con nuevas tecnologías y digitalización**.

## Propuesta de solución

Como solución, se planteó la **migración y modernización de la infraestructura** utilizando **servicios de computación en la nube**, con el objetivo de mejorar:

- Disponibilidad
- Seguridad
- Escalabilidad
- Eficiencia operativa
- Experiencia del cliente

La propuesta es **completamente teórica** y se basa en un diseño arquitectónico en la nube.

## Selección del proveedor de servicios en la nube

Como parte del proyecto, se realizó la selección de un proveedor de servicios en la nube.  
Tras el análisis de distintas alternativas, se **seleccionó Amazon Web Services (AWS)** como plataforma de nube.

### Ventajas de la propuesta de solución con AWS

- **Alta disponibilidad (99.99%)**, asegurando continuidad operativa
- **Protección de la información y recuperación ante fallos** mediante Amazon S3 y AWS Backup
- **Separación de servidores internos y de uso del cliente**, mejorando eficiencia y desempeño
- **Uso de Amazon RDS con MySQL**, facilitando la migración desde la infraestructura actual
- **Gestión de transacciones mediante API Gateway y AWS Lambda**, sin sobrecargar los servidores
- **Modelo de pago por uso**, optimizando costos según las necesidades reales

## Infraestructura propuesta

La arquitectura propuesta contempla dos esquemas principales en **AWS EC2**, ambos operando bajo **Ubuntu Server LTS (Linux, 64 bits)**:

### Esquema de uso interno

- Instancia **EC2 C5a.16xlarge** (64 vCPU, 128 GiB RAM)
- Bases de datos implementadas en **Amazon RDS (MySQL)**
- Base de datos central: **DB FINCA HN**
- Bases transaccionales adicionales:
  - DB Clientes
  - DB Organizaciones
- Implementación de **Read Replica** para consultas masivas
- Integración con **Amazon S3 y AWS Backup** para respaldos
- Flujo de consultas internas mediante API REST y funciones Lambda

### Esquema de uso para el cliente

- Instancia **EC2 M5.4xlarge** (16 vCPU, 64 GiB RAM)
- Servidor web orientado a:
  - Consultas
  - Pagos
  - Transferencias
  - Solicitudes de crédito
- Uso de **API Gateway y AWS Lambda** como intermediarios
- Sistema de notificaciones activado solo ante eventos transaccionales relevantes


La arquitectura propuesta puede observarse en la siguiente imagen:

<p align="center">
  <img src="../../IMAGENES/4.png" width="1200">
</p>

## Ventajas generales de la propuesta

- Escalabilidad bajo demanda
- Alta disponibilidad y tolerancia a fallos
- Separación clara de cargas de trabajo
- Mayor eficiencia operativa
- Mejora en la experiencia del cliente
- Optimización de costos

## Condiciones y limitantes

- Necesidad de auditoría previa del sistema AS/400
- Reescritura o refactorización de aplicaciones
- Inversión inicial elevada
- Dependencia del proveedor de nube
- Requerimiento de personal capacitado en AWS
- Dependencia de la conectividad de red
- Necesidad de pruebas exhaustivas antes de la migración

## Conclusiones

1. La infraestructura actual presenta limitaciones significativas en escalabilidad y digitalización.
2. La migración a AWS representa una solución estratégica y sostenible.
3. La propuesta mejora la interacción con los clientes y optimiza los procesos internos.
4. El uso de servicios administrados y arquitectura desacoplada garantiza eficiencia, seguridad y continuidad operativa.
