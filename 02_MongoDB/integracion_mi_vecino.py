
import pyodbc
from pymongo import MongoClient


conexion_sql = None
cliente_mongo = None

try:
    # 1. Conectar con SQL Server
    conexion_sql = pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        "SERVER=localhost;"
        "DATABASE=mi_vecino;"
        "Trusted_Connection=yes;"
        "TrustServerCertificate=yes;",
        timeout=10
    )

    print("Conexion SQL Server: EXITOSA")

    cursor = conexion_sql.cursor()

    cursor.execute("""
        SELECT
            id_producto,
            nombre,
            precio,
            CATEGORIA_id_categoria
        FROM dbo.PRODUCTO
        ORDER BY id_producto
    """)

    filas = cursor.fetchall()

    print("Productos encontrados en SQL Server:", len(filas))

    # 2. Conectar con MongoDB
    cliente_mongo = MongoClient(
        "mongodb://localhost:27017/",
        serverSelectionTimeoutMS=5000
    )

    cliente_mongo.admin.command("ping")

    print("Conexion MongoDB: EXITOSA")

    db = cliente_mongo["mi_vecino_nosql"]
    nombre_coleccion = "productos_integracion_prueba"

    # Evitar modificar una coleccion preexistente.
    if nombre_coleccion in db.list_collection_names():
        raise RuntimeError(
            "La coleccion de prueba ya existe. "
            "No se modificaron sus documentos."
        )

    # 3. Preparar los productos
    productos = []

    for fila in filas:
        productos.append({
            "_id": int(fila.id_producto),
            "nombre": str(fila.nombre),
            "precio": float(fila.precio),
            "id_categoria": int(fila.CATEGORIA_id_categoria),
            "origen": "SQL Server"
        })

    # 4. Transferir a una coleccion nueva
    if productos:
        db[nombre_coleccion].insert_many(
            productos,
            ordered=True
        )
        print("Transferencia completada")
    else:
        print("No hay productos para transferir")

    # 5. Verificar cantidad e integridad
    coleccion = db[nombre_coleccion]

    total_mongo = coleccion.count_documents({})

    print("Productos en MongoDB:", total_mongo)

    errores = 0

    for producto in productos:
        documento = coleccion.find_one({
            "_id": producto["_id"]
        })

        if documento is None or any(
            documento.get(campo) != producto[campo]
            for campo in producto
        ):
            errores += 1

    print("Diferencias detectadas:", errores)

    if len(productos) == total_mongo and errores == 0:
        print("RESULTADO: INTEGRACION EXITOSA")
    else:
        print("RESULTADO: REQUIERE REVISION")

except Exception as error:
    print("ERROR EN LA INTEGRACION:")
    print(error)

finally:
    if conexion_sql is not None:
        conexion_sql.close()

    if cliente_mongo is not None:
        cliente_mongo.close()
