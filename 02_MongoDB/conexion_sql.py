
import pyodbc

try:
    conexion = pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        "SERVER=localhost;"
        "DATABASE=mi_vecino;"
        "Trusted_Connection=yes;"
        "TrustServerCertificate=yes;",
        timeout=10
    )

    print("CONEXION EXITOSA A SQL SERVER")

    cursor = conexion.cursor()

    cursor.execute("SELECT @@VERSION")
    print(cursor.fetchone()[0])

    cursor.execute("SELECT COUNT(*) FROM dbo.PRODUCTO")
    print("Productos registrados:", cursor.fetchone()[0])

    conexion.close()

except pyodbc.Error as error:
    print("ERROR DE CONEXION:")
    print(error)
