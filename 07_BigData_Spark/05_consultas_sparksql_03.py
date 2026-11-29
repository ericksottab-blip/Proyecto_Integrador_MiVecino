import os
import sys
import pyodbc
from pyspark.sql import SparkSession

# Configurar la ruta de Python
os.environ["PYSPARK_PYTHON"] = sys.executable
os.environ["PYSPARK_DRIVER_PYTHON"] = sys.executable

# Iniciar Apache Spark
spark = SparkSession.builder \
    .appName("MiVecino_SparkSQL_03") \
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

# Extraer los registros de ventas
cursor.execute("""
    SELECT
        FechaKey,
        Cantidad,
        ImporteVenta
    FROM dbo.FactVentasSimuladas
""")

ventas = [tuple(fila) for fila in cursor.fetchall()]

df_ventas = spark.createDataFrame(
    ventas,
    ["FechaKey", "Cantidad", "ImporteVenta"]
)

# Configurar los decimales
df_ventas = df_ventas.withColumn(
    "ImporteVenta",
    df_ventas["ImporteVenta"].cast("decimal(12,2)")
)

# Extraer la dimension Fecha Simulada
cursor.execute("""
    SELECT
        FechaKey,
        Anio,
        Mes,
        Trimestre
    FROM dbo.DimFechaSimulada
""")

fechas = [tuple(fila) for fila in cursor.fetchall()]

df_fechas = spark.createDataFrame(
    fechas,
    ["FechaKey", "Anio", "Mes", "Trimestre"]
)

# Almacenar los DataFrames en memoria
df_ventas.cache()
df_fechas.cache()

total = df_ventas.count()
df_fechas.count()

# Crear vistas temporales
df_ventas.createOrReplaceTempView("FactVentas")
df_fechas.createOrReplaceTempView("DimFecha")

# Consulta 03: Ventas mensuales por anio
resultado = spark.sql("""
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
    ORDER BY
        D.Anio ASC,
        D.Mes ASC
""")

print("\nCONSULTA 03 - SPARKSQL")
print("ANALISIS DE VENTAS MENSUALES POR ANIO")
print("Total de registros procesados:", total)

resultado.show(50, truncate=False)

print("Total de periodos mensuales:", resultado.count())

# Liberar recursos
df_ventas.unpersist()
df_fechas.unpersist()

cursor.close()
conexion.close()
spark.stop()
