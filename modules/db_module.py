
# Guardar sugerencias en MySQL
import mysql.connector
from datetime import datetime

import mysql.connector
from datetime import datetime
from typing import List, Dict, Any, Optional, Tuple
import random
import string

DB_CONFIG = {
    'host': 'localhost', 
    'user': 'root', 
    'password': 'Admin1234', #Configurar contraseña
    'database': 'transitodb', #Configurar db
    'port': '3306'#Configurar puerto
}

def get_db_connection():
    """Establece y devuelve una nueva conexión a la base de datos."""
    return mysql.connector.connect(**DB_CONFIG)


def save_suggestion(id_pelicula, titulo, usuario):
    conn = get_db_connection()
    cursor = conn.cursor()
    query = "INSERT INTO sugerencias (id_pelicula, titulo, usuario, fecha) VALUES (%s, %s, %s, %s)"
    cursor.execute(query, (id_pelicula, titulo, usuario, datetime.now()))
    conn.commit()
    cursor.close()
    conn.close()
    
def save_multiple_suggestions(all_items: List[Tuple[int, str, str]]) -> int:
    """
    Guarda múltiples sugerencias en un solo lote (BATCH INSERT) en MySQL.

    :param suggestions_list: Lista de tuplas, donde cada tupla es (id_pelicula, titulo, usuario).
    :return: El número de filas insertadas.
    """
    if not all_items:
        return 0

    conn = None
    inserted_count = 0
    
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        
        
        suggestions_list = []
        
        # 1. Recuperar los registros de TODO el Treeview
        for values in all_items:
                        
            # El orden de los valores en el Treeview es: 
            # (ID_Película, Título, Sinopsis_ES, ClasifAudiencia)            
            try:
                # item() con 'values' devuelve la tupla de datos de la fila
                # values = item_id(item_id, 'values')
                
                # Tomamos solo ID_Película, Título, y añadimos el usuario
                id_pelicula = int(values[0]) 
                titulo = str(values[1])
                user = "TurbiSoft"  # El nombre de usuario se toma del atributo de la App
                # dFecha = datetime.now
                
                # Formato esperado por save_multiple_suggestions: (int, str, str)
                suggestions_list.append((id_pelicula, titulo, user))
                
            except (ValueError, IndexError) as e:
                # Esto ocurre si una fila no tiene 4 columnas o el ID no es entero
                print(f"Error al procesar el valor del Treeview: {values}. Error: {e}")
                continue # Saltar esta fila si hay un error
        
        # Consulta de inserción preparada
        query = "INSERT INTO sugerencias (id_pelicula, titulo, usuario, fecha) VALUES (%s, %s, %s, %s)"
        
        # Preparar los datos para la inserción: Añadir la fecha actual a cada tupla
        data_to_insert = [
            (*suggestion, datetime.now()) for suggestion in suggestions_list
        ]
        
        # Ejecutar la inserción en lote (executemany)
        cursor.executemany(query, data_to_insert)
        conn.commit()
        inserted_count = cursor.rowcount

    except mysql.connector.Error as err:
        print(f"Error durante la inserción por lotes: {err}")
        # En caso de error, es crucial que se deshaga la transacción o se registre el error.
        if conn:
            conn.rollback()
        raise # Propagar el error
        
    finally:
        if conn and conn.is_connected():
            cursor.close()
            conn.close()
            
    return inserted_count


def save_all_suggestions(tree, usuario) -> int:
    """
    Recorre todos los registros del Treeview y los guarda en la tabla sugerencias.
    :param tree: instancia del Treeview con los datos.
    :param usuario: nombre del usuario que realiza la acción.
    """
    try:
        import mysql.connector
        from datetime import datetime

        conn = get_db_connection()
        cursor = conn.cursor()
        query = "INSERT INTO sugerencias (id_pelicula, titulo, usuario, fecha) VALUES (%s, %s, %s, %s)"

        for item_id in tree.get_children():
            valores = tree.item(item_id)['values']
            id_pelicula = valores[0]
            titulo = valores[1]
            
            ## usuario aleatorio
            cUsuario = generate_random_username(8)
            cursor.execute(query, (id_pelicula, titulo, usuario, datetime.now()))
            inserted_count = cursor.rowcount

        conn.commit()
        cursor.close()
        conn.close()
        return inserted_count
    except Exception as err:
        print(f"Error durante la inserción por lotes: {err}")
        # En caso de error, es crucial que se deshaga la transacción o se registre el error.
        if conn:
            conn.rollback()
        raise # Propagar el error
        
    finally:
        if conn and conn.is_connected():
            cursor.close()
            conn.close()
            

def save_all_suggestions2(tree, usuario):
    conn = get_db_connection()
    cursor = conn.cursor()
    query = "INSERT INTO sugerencias (id_pelicula, titulo, usuario, fecha) VALUES (%s, %s, %s, %s)"
    for item_id in tree.get_children():
        valores = tree.item(item_id)['values']
        cursor.execute(query, (valores[0], valores[1], usuario, datetime.now()))
    conn.commit()
    cursor.close()
    conn.close()


         
    
def generate_random_username(length: int = 8, include_digits: bool = True, include_uppercase: bool = False) -> str:
        """
        Genera una cadena alfanumérica aleatoria de una longitud específica.

        Utiliza letras minúsculas (a-z) por defecto, y puede incluir dígitos (0-9)
        y letras mayúsculas (A-Z) según los argumentos.

        Args:
            length (int): La longitud deseada de la cadena. Por defecto es 8.
            include_digits (bool): Si True, incluye dígitos (0-9).
            include_uppercase (bool): Si True, incluye letras mayúsculas (A-Z).

        Returns:
            str: La cadena aleatoria generada.
        """
        # Define la base de caracteres (letras minúsculas)
        characters = string.ascii_lowercase

        # Añade dígitos si se solicita
        if include_digits:
            characters += string.digits

        # Añade letras mayúsculas si se solicita
        if include_uppercase:
            characters += string.ascii_uppercase

        # Asegura que la longitud sea positiva
        if length <= 0:
            return ""

        # Usa random.choice para seleccionar 'length' caracteres de la cadena 'characters'
        # y luego usa ''.join() para unirlos en una sola cadena.
        random_string = ''.join(random.choice(characters) for i in range(length))

        return random_string

    