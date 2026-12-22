import mysql.connector
from mysql.connector import Error

def get_connection():
    try:
        conn = mysql.connector.connect(
            host="localhost",
            user="root",       # Default Laragon
            password="",       # Default Laragon (kosong)
            database="db_buku_cerita_anak"
        )
        return conn
    except Error as e:
        print(f"Gagal terhubung ke MySQL: {e}")
        return None