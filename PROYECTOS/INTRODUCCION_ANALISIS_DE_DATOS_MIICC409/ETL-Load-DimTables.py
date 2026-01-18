import pandas as pd
import os
from sqlalchemy import create_engine, text
import time

# --- RUTAS ---
ruta_archivos = os.path.join(os.path.dirname(os.path.abspath(__file__)),'insumos_dimensiones\\')
ruta_script_sql = os.path.join(os.path.dirname(os.path.abspath(__file__)),'scripts_sql\\etl_load_data\\')


# --- PARÁMETROS DB ---
host = "proyectofinalmiicc409.ckviii48ez1f.us-east-1.rds.amazonaws.com"
user = "postgres"
password = "admin_2025"
database = "transtats_bts"


engine = create_engine(f"postgresql+psycopg2://{user}:{password}@{host}:5432/{database}")



# --- FUNCIÓN PARA CARGAR DATA ---
def load_data_csv(archive_csv,table_name_db):

    #Leemos el archivo csv
    df=pd.read_csv(ruta_archivos + archive_csv, sep=",",keep_default_na=False)

    # Convertimos los nombres de las columnas a minúsculas
    df.columns = df.columns.str.lower()
    
    #Limpiamos la columnas descripcion
    df["description"] = df["description"].str.replace('"', '', regex=False)

    try:
        #Cargamos los archvivos a la db
        df.to_sql(name=table_name_db, con=engine, if_exists= 'replace', index=False)

        #Verificamos la carga
        print("✅✅ se cargo correctamenente el archivo: ", archive_csv , " en la tabla ",table_name_db)


    except Exception:
        print("❌ Error al cargar los datos del archivo:", archive_csv )






# -----------------------------
# ---------PASO DEL ETL-------
# -----------------------------

# ------------------------------------------------------------------------
# EXTRACCIÓN DE DATOS Y CARGA DE ARCHIVOS CSV A TABLAS TEMPORALES (STAGING)
# -------------------------------------------------------------------------
inicio_total = time.time()


#Indefificamos los nombres de los archivos para las dim's
archivos = os.listdir(ruta_archivos)

print("⏳ Iniciando carga de archivos CSV...\n")
inicio_carga = time.time()

for i in range(len(archivos)):
    #Obtenemos el archivo a ingestar cvs a ingestar en staging_zone
    archive_name = archivos[i]
    
    #agregamos el nombre de la tabla a ingestar staging_zone
    name_table = os.path.splitext(archivos[i].lower())[0]
    
    #Cargamos los archivos a la db
    load_data_csv(archive_name,name_table)

fin_carga = time.time()
print(f"⏱ Tiempo de carga CSV → {fin_carga - inicio_carga:.2f} segundos\n")


# ----------------------------------------------------------
# TRANSFORMACIÓN DE DATOS Y CARGA DE DATOS A LAS TABLA DIM
# ----------------------------------------------------------
print("⏳ Ejecutando script SQL de transformación...\n")
inicio_sql = time.time()


try:
    with engine.connect() as conn:
        with open(ruta_script_sql + 'ETL_DimTables.sql', "r", encoding="utf-8") as file:
            sql_texto = file.read()  # leemos el .sql completo

        conn.execute(text(sql_texto))   # ejecutamos el script
        conn.commit()

    print("✅ Script SQL ejecutado correctamente")

except Exception as e:
    print("❌ Error al ejecutar el script SQL")
    print(e)

fin_sql = time.time()
print(f"⏱ Tiempo del script SQL → {fin_sql - inicio_sql:.2f} segundos\n")


# ----------------------------------------
# FIN DEL PROCESO COMPLETO
# ----------------------------------------
fin_total = time.time()
print(f"✅✅⏱ Tiempo total del ETL → {fin_total - inicio_total:.2f} segundos")