import os
import sys
import time
import pyodbc
import statistics
from pyspark.sql import SparkSession

# Configurar la ruta de Python
os.environ["PYSPARK_PYTHON"] = sys.executable
os.environ["PYSPARK_DRIVER_PYTHON"] = sys.executable

# Iniciar Apache Spark
spark = SparkSession.builder \
    .appName("MiVecino_Comparacion") \
    .master("local[*]") \
    .config("spark.pyspark.python", sys.executable) \
    .getOrCreate()

spark.sparkContext.setLogLevel("ERROR")

# Conexion con SQL Server
conexion = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=DW_MiVecino;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

cursor = conexion.cursor()

# CONSULTA EN SQL SERVER
consulta_sql = """
    SELECT
        D.Anio,
        D.Trimestre,
        D.Mes,
        COUNT(*) AS TotalRegistros,
        SUM(V.Cantidad) AS UnidadesVendidas,
        SUM(V.ImporteVenta) AS IngresosTotales,
        ROUND(AVG(V.ImporteVenta), 2) AS ImportePromedio
    FROM dbo.FactVentasSimuladas V
    INNER JOIN dbo.DimFechaSimulada D
        ON V.FechaKey = D.FechaKey
    GROUP BY
        D.Anio,
        D.Trimestre,
        D.Mes
    ORDER BY D.Anio, D.Mes
"""

# Medir la carga de datos hacia Spark
inicio_carga = time.perf_counter()

cursor.execute("""
    SELECT FechaKey, Cantidad, ImporteVenta
    FROM dbo.FactVentasSimuladas
""")

ventas = [tuple(fila) for fila in cursor.fetchall()]

df_ventas = spark.createDataFrame(
    ventas,
    ["FechaKey", "Cantidad", "ImporteVenta"]
)

df_ventas = df_ventas.withColumn(
    "ImporteVenta",
    df_ventas["ImporteVenta"].cast("decimal(12,2)")
)

cursor.execute("""
    SELECT FechaKey, Anio, Mes, Trimestre
    FROM dbo.DimFechaSimulada
""")

fechas = [tuple(fila) for fila in cursor.fetchall()]

df_fechas = spark.createDataFrame(
    fechas,
    ["FechaKey", "Anio", "Mes", "Trimestre"]
)

# Almacenar y materializar los DataFrames
df_ventas.cache()
df_fechas.cache()

total = df_ventas.count()
df_fechas.count()

df_ventas.createOrReplaceTempView("FactVentas")
df_fechas.createOrReplaceTempView("DimFecha")

tiempo_carga = (time.perf_counter() - inicio_carga) * 1000

# CONSULTA EN SPARKSQL
consulta_spark = """
    SELECT
        D.Anio,
        D.Trimestre,
        D.Mes,
        COUNT(*) AS TotalRegistros,
        SUM(V.Cantidad) AS UnidadesVendidas,
        SUM(V.ImporteVenta) AS IngresosTotales,
        ROUND(AVG(V.ImporteVenta), 2) AS ImportePromedio
    FROM FactVentas V
    INNER JOIN DimFecha D
        ON V.FechaKey = D.FechaKey
    GROUP BY
        D.Anio,
        D.Trimestre,
        D.Mes
    ORDER BY D.Anio, D.Mes
"""

# Calentamiento previo de ambos motores
cursor.execute(consulta_sql)
cursor.fetchall()

spark.sql(consulta_spark).collect()

# Listas para almacenar los tiempos
tiempos_sql = []
tiempos_spark = []

print("\nCOMPARACION DE RENDIMIENTO")
print("Total de registros:", total)
print("Numero de pruebas: 5")
print("Unidad de medicion: milisegundos")

# Ejecutar cinco pruebas
for i in range(5):

    # Medir SQL Server
    inicio = time.perf_counter()

    cursor.execute(consulta_sql)
    resultado_sql = cursor.fetchall()

    fin = time.perf_counter()

    tiempo_sql = (fin - inicio) * 1000
    tiempos_sql.append(tiempo_sql)

    # Medir Apache Spark
    inicio = time.perf_counter()

    resultado_spark = spark.sql(
        consulta_spark
    ).collect()

    fin = time.perf_counter()

    tiempo_spark = (fin - inicio) * 1000
    tiempos_spark.append(tiempo_spark)

    print(f"\nPRUEBA {i + 1}")
    print(f"SQL Server:   {tiempo_sql:.2f} ms")
    print(f"Apache Spark: {tiempo_spark:.2f} ms")

# Calcular tiempos promedio
promedio_sql = statistics.mean(tiempos_sql)
promedio_spark = statistics.mean(tiempos_spark)

# Validar la equivalencia de los resultados
datos_sql = [tuple(fila) for fila in resultado_sql]
datos_spark = [tuple(fila) for fila in resultado_spark]

coinciden = datos_sql == datos_spark

print("\n======================================")
print("RESULTADOS FINALES")
print("======================================")

print(f"Registros procesados: {total}")
print(f"Periodos SQL Server: {len(resultado_sql)}")
print(f"Periodos Apache Spark: {len(resultado_spark)}")
print(f"Resultados coincidentes: {coinciden}")

print(f"\nPromedio SQL Server: {promedio_sql:.2f} ms")
print(f"Promedio Apache Spark: {promedio_spark:.2f} ms")

print(f"Carga de datos a Spark: {tiempo_carga:.2f} ms")

# Determinar el motor mas rapido
if promedio_sql < promedio_spark:
    print("\nMotor mas rapido: SQL Server")
    print(f"Relacion: {promedio_spark / promedio_sql:.2f} veces")

elif promedio_spark < promedio_sql:
    print("\nMotor mas rapido: Apache Spark")
    print(f"Relacion: {promedio_sql / promedio_spark:.2f} veces")

else:
    print("\nAmbos motores tienen el mismo tiempo promedio")

# Liberar recursos
df_ventas.unpersist()
df_fechas.unpersist()

cursor.close()
conexion.close()
spark.stop()
