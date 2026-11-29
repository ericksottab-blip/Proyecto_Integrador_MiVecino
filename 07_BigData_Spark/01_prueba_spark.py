
from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .appName("BigData_MiVecino") \
    .master("local[*]") \
    .getOrCreate()

print("Apache Spark iniciado correctamente")
print("Version de Spark:", spark.version)

datos = spark.range(1, 11)
datos.show()

print("Total de registros:", datos.count())

spark.stop()
