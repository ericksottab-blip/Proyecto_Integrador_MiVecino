
from pymongo import MongoClient

try:
    cliente = MongoClient(
        "mongodb://localhost:27017/",
        serverSelectionTimeoutMS=5000
    )

    cliente.admin.command("ping")

    print("CONEXION EXITOSA A MONGODB")

    db = cliente["mi_vecino_nosql"]

    print("Base de datos:", db.name)
    print("Colecciones:", db.list_collection_names())

    total = db["productos"].count_documents({})

    print("Productos registrados:", total)

    cliente.close()

except Exception as error:
    print("ERROR DE CONEXION:")
    print(error)
