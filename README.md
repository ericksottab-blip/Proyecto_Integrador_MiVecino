\# Proyecto Integrador - Bodega Mi Vecino



\## 1. Descripción del proyecto



El presente proyecto integrador desarrolla una solución tecnológica para la gestión, procesamiento y análisis de datos de la bodega Mi Vecino, aplicando conocimientos del curso de Base de Datos Avanzadas y Big Data.



El proyecto integra bases de datos relacionales y no relacionales, procesos ETL, almacenamiento dimensional, análisis multidimensional, inteligencia de negocios y procesamiento de grandes volúmenes de datos.



\## 2. Objetivo general



Implementar una solución integrada de gestión y análisis de datos que permita mejorar el manejo de la información comercial y facilitar la toma de decisiones de la bodega Mi Vecino.



\## 3. Tecnologías utilizadas



\- Microsoft SQL Server.

\- SQL Server Management Studio (SSMS).

\- MongoDB y Mongosh.

\- Python.

\- Visual Studio 2022.

\- SQL Server Integration Services (SSIS).

\- SQL Server Analysis Services (SSAS).

\- Power BI Desktop.

\- Apache Spark (PySpark).

\- Visual Studio Code.

\- Git.



\## 4. Estructura del repositorio



| Directorio | Contenido |

|---|---|

| 01\_SQL\_Server | Base de datos relacional, scripts SQL, seguridad, respaldo y optimización. |

| 02\_MongoDB | Operaciones CRUD e integración con SQL Server mediante Python. |

| 03\_DataWarehouse | Creación y verificación del almacén de datos dimensional. |

| 04\_ETL\_SSIS | Proyecto de extracción, transformación y carga de datos. |

| 05\_OLAP\_SSAS | Proyecto de análisis multidimensional y cubo OLAP. |

| 06\_PowerBI | Dashboard interactivo de indicadores comerciales. |

| 07\_BigData\_Spark | Simulación, procesamiento y análisis de datos mediante Apache Spark. |

| 08\_Documentacion | Informe final del proyecto integrador. |



\## 5. Componentes implementados



\### 5.1. Base de datos relacional



\- Creación de la base de datos mi\_vecino.

\- Implementación de 15 tablas iniciales.

\- Inserción de registros.

\- Transacciones con COMMIT y ROLLBACK.

\- Triggers de auditoría y validación.

\- Cursores.

\- Procedimientos almacenados.

\- Funciones escalares.

\- Roles, usuarios y permisos.

\- Respaldo y restauración.

\- Optimización mediante índices.



\### 5.2. Base de datos no relacional



\- Implementación de MongoDB.

\- Operaciones CRUD.

\- Conexión mediante Python.

\- Integración de productos desde SQL Server hacia MongoDB.



\### 5.3. Data Warehouse



Implementación de un modelo dimensional en la base de datos DW\_MiVecino, compuesto por:



\- DimProducto.

\- DimCliente.

\- DimFecha.

\- FactVentas.



\### 5.4. Procesos ETL



Implementación de procesos de extracción, transformación y carga mediante SQL Server Integration Services, permitiendo trasladar la información de la base transaccional al Data Warehouse.



\### 5.5. Análisis multidimensional OLAP



Implementación del cubo multidimensional Cubo\_MiVecino mediante SQL Server Analysis Services.



Se realizaron operaciones de análisis como:



\- Drill-down.

\- Roll-up.

\- Slice.



\### 5.6. Inteligencia de negocios



Desarrollo de un dashboard interactivo en Power BI conectado al Data Warehouse, permitiendo visualizar indicadores de ventas, ingresos, productos y categorías.



\### 5.7. Big Data



Implementación de Apache Spark mediante Python para el procesamiento de 100 000 registros simulados de detalles de ventas.



Se desarrollaron las siguientes actividades:



\- Conexión con SQL Server.

\- Procesamiento mediante DataFrames.

\- Agrupación y agregación de datos.

\- Consultas mediante Spark SQL.

\- Comparación de rendimiento entre SQL Server y Apache Spark.



\## 6. Requisitos de ejecución



\- SQL Server y SQL Server Management Studio.

\- MongoDB y Mongosh.

\- Visual Studio con las extensiones SSIS y SSAS.

\- Instancia de Analysis Services multidimensional.

\- Power BI Desktop.

\- Python.

\- Java JDK.

\- Controlador ODBC para SQL Server.

\- Librerías PySpark, PyODBC y PyMongo.

\- Git.



Las conexiones, nombres de servidor y rutas locales deben configurarse según el entorno de ejecución.



\## 7. Orden de ejecución



1\. Crear la base de datos mi\_vecino.

2\. Insertar los datos iniciales.

3\. Ejecutar los scripts de transacciones, triggers, cursores, procedimientos y funciones.

4\. Configurar los roles y permisos de la base de datos original.

5\. Realizar el respaldo y restaurar la base mi\_vecino\_prueba.

6\. Ejecutar las pruebas de seguridad y optimización en la base restaurada.

7\. Ejecutar la integración entre SQL Server y MongoDB.

8\. Crear el Data Warehouse.

9\. Ejecutar los procesos ETL mediante SSIS.

10\. Implementar y procesar el cubo OLAP mediante SSAS.

11\. Abrir y actualizar el dashboard de Power BI.

12\. Generar los registros simulados para Big Data.

13\. Ejecutar los scripts de Apache Spark.



Los scripts de prueba deben ejecutarse considerando sus dependencias y evitando duplicar los registros existentes.



\## 8. Resultados obtenidos



\- Implementación de una base de datos relacional funcional.

\- Integración de información entre SQL Server y MongoDB.

\- Implementación de un Data Warehouse.

\- Automatización de la carga de datos mediante SSIS.

\- Implementación de un cubo multidimensional OLAP.

\- Desarrollo de un dashboard interactivo en Power BI.

\- Procesamiento de 100 000 registros simulados mediante Apache Spark.



\### Comparación de rendimiento



| Tecnología | Registros procesados | Tiempo promedio |

|---|---:|---:|

| SQL Server | 100 000 | 18.92 ms |

| Apache Spark | 100 000 | 281.62 ms |



Ambas tecnologías generaron resultados equivalentes en la consulta mensual evaluada. SQL Server presentó un menor tiempo de ejecución bajo las condiciones locales del experimento.



Los tiempos corresponden a la ejecución de las consultas, sin incluir la carga inicial de datos en Spark.



\## 9. Documentación



El informe final contiene el desarrollo del proyecto, evidencias de implementación, pruebas realizadas, análisis de resultados, conclusiones y recomendaciones.



\## 10. Información académica



\- Universidad: Universidad Privada del Norte (UPN).

\- Carrera: Ingeniería de Sistemas Computacionales.

\- Curso: Base de Datos Avanzadas y Big Data.

\- Grupo: 02.

\- Año: 2026.



Proyecto desarrollado con fines académicos.

