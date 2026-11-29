import pyodbc

# Configuracion de la conexion
conexion = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=DW_MiVecino;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

print("Conexion exitosa con SQL Server")

cursor = conexion.cursor()

# Verificar los registros simulados
cursor.execute("""
    SELECT COUNT(*)
    FROM dbo.FactVentasSimuladas
""")

total = cursor.fetchone()[0]

print("Base de datos: DW_MiVecino")
print("Total de registros simulados:", total)

cursor.close()
conexion.close()

print("Conexion cerrada correctamente")
