import os
import sys
import pyodbc
from pyspark.sql import SparkSession
from pyspark.sql import functions as F

# Configurar la ruta correcta de Python
os.environ["PYSPARK_PYTHON"] = sys.executable
os.environ["PYSPARK_DRIVER_PYTHON"] = sys.executable

# Iniciar Apache Spark
spark = SparkSession.builder \
    .appName("MiVecino_DataFrame") \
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

# Extraer los registros simulados
cursor.execute("""
    SELECT
        VentaDetalleKey,
        ProductoKey,
        ClienteKey,
        FechaKey,
        Cantidad,
        PrecioUnitario,
        ImporteVenta
    FROM dbo.FactVentasSimuladas
""")

registros = [tuple(fila) for fila in cursor.fetchall()]

columnas = [
    "VentaDetalleKey",
    "ProductoKey",
    "ClienteKey",
    "FechaKey",
    "Cantidad",
    "PrecioUnitario",
    "ImporteVenta"
]

# Crear DataFrame de Apache Spark
df = spark.createDataFrame(registros, columnas)

# Ajustar los decimales de los importes
df = df.withColumn(
    "PrecioUnitario",
    df["PrecioUnitario"].cast("decimal(10,2)")
)

df = df.withColumn(
    "ImporteVenta",
    df["ImporteVenta"].cast("decimal(12,2)")
)

# Almacenar el DataFrame en memoria
df.cache()

# Materializar todos los registros
total = df.count()

print("\nDATAFRAME DE VENTAS SIMULADAS")

# Mostrar estructura
df.printSchema()

# Mostrar los primeros 10 registros
df.show(10)

# Contar registros
print("Total de registros:", total)



# Extraer el año de la clave de fecha
df = df.withColumn(
    "Anio",
    F.substring(F.col("FechaKey").cast("string"), 1, 4).cast("int")
)

# Agrupar las ventas por año
resultado = df.groupBy("Anio").agg(
    F.count("*").alias("TotalRegistros"),
    F.sum("Cantidad").alias("UnidadesVendidas"),
    F.sum("ImporteVenta").alias("IngresosTotales")
).orderBy("Anio")

print("\nANALISIS DE VENTAS POR ANIO - DATAFRAME")

resultado.show(truncate=False)

# Liberar la memoria utilizada
df.unpersist()

# Cerrar la conexion y finalizar Spark
cursor.close()
conexion.close()
spark.stop()