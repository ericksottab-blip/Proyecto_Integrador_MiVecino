import os
import sys
import pyodbc
from pyspark.sql import SparkSession

# Configurar la ruta de Python
os.environ["PYSPARK_PYTHON"] = sys.executable
os.environ["PYSPARK_DRIVER_PYTHON"] = sys.executable

# Iniciar Apache Spark
spark = SparkSession.builder \
    .appName("MiVecino_SparkSQL_02") \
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
        ProductoKey,
        Cantidad,
        ImporteVenta
    FROM dbo.FactVentasSimuladas
""")

ventas = [tuple(fila) for fila in cursor.fetchall()]

df_ventas = spark.createDataFrame(
    ventas,
    ["ProductoKey", "Cantidad", "ImporteVenta"]
)

# Configurar los decimales
df_ventas = df_ventas.withColumn(
    "ImporteVenta",
    df_ventas["ImporteVenta"].cast("decimal(12,2)")
)

# Extraer la dimension Producto
cursor.execute("""
    SELECT
        ProductoKey,
        NombreProducto,
        NombreCategoria
    FROM dbo.DimProducto
""")

productos = [tuple(fila) for fila in cursor.fetchall()]

df_productos = spark.createDataFrame(
    productos,
    ["ProductoKey", "NombreProducto", "NombreCategoria"]
)

# Almacenar los DataFrames en memoria
df_ventas.cache()
df_productos.cache()

total = df_ventas.count()
df_productos.count()

# Crear vistas temporales
df_ventas.createOrReplaceTempView("FactVentas")
df_productos.createOrReplaceTempView("DimProducto")

# Consulta 02: Top 5 productos mas vendidos
resultado = spark.sql("""
    SELECT
        P.NombreProducto AS Producto,
        P.NombreCategoria AS Categoria,
        COUNT(*) AS TotalRegistros,
        SUM(V.Cantidad) AS UnidadesVendidas,
        SUM(V.ImporteVenta) AS IngresosTotales
    FROM FactVentas V
    INNER JOIN DimProducto P
        ON V.ProductoKey = P.ProductoKey
    GROUP BY
        P.ProductoKey,
        P.NombreProducto,
        P.NombreCategoria
    ORDER BY UnidadesVendidas DESC, P.ProductoKey ASC
    LIMIT 5
""")

print("\nCONSULTA 02 - SPARKSQL")
print("TOP 5 PRODUCTOS MAS VENDIDOS")
print("Total de registros procesados:", total)

resultado.show(truncate=False)

# Liberar recursos
df_ventas.unpersist()
df_productos.unpersist()

cursor.close()
conexion.close()
spark.stop()
