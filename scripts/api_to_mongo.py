import requests
from pymongo import MongoClient
from datetime import datetime
import logging
import os

# ==========================================
# CREAR CARPETA LOGS SI NO EXISTE
# ==========================================

os.makedirs("logs", exist_ok=True)

# ==========================================
# CONFIGURACIÓN LOGS
# ==========================================

logging.basicConfig(
    filename="logs/importacion.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

# ==========================================
# CONEXIÓN MONGODB
# ==========================================

client = MongoClient(
    "mongodb://localhost:27017/",
    directConnection=True
)

db = client["ecommerce"]

coleccion = db["productos_api"]

# ==========================================
# API
# ==========================================

url = "https://dummyjson.com/products"

try:

    logging.info("Iniciando importación desde API")

    response = requests.get(url)

    # Validar respuesta
    if response.status_code != 200:

        logging.error("Error al consumir API")
        print("Error al consumir API")
        exit()

    datos = response.json()

    productos = datos["products"]

    # ==========================================
    # LIMPIAR COLECCIÓN
    # ==========================================

    coleccion.delete_many({})

    # ==========================================
    # AGREGAR FECHA
    # ==========================================

    for producto in productos:

        producto["fecha_importacion"] = datetime.now()

    # ==========================================
    # INSERTAR DATOS
    # ==========================================

    coleccion.insert_many(productos)

    mensaje = f"Se insertaron {len(productos)} productos correctamente"

    print(mensaje)

    logging.info(mensaje)

except Exception as e:

    logging.error(f"Error general: {str(e)}")

    print("Ocurrió un error:", e)