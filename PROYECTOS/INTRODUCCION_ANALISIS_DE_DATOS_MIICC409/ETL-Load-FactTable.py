import pandas as pd
import os
from sqlalchemy import create_engine, text
import time
import shutil

# --- RUTAS ---
ruta_archivos_carga = os.path.join(os.path.dirname(os.path.abspath(__file__)),'insumos_tabla_hecho\\carga\\')
ruta_archivos_procesados = os.path.join(os.path.dirname(os.path.abspath(__file__)),'insumos_tabla_hecho\\procesados\\')
ruta_script_sql = os.path.join(os.path.dirname(os.path.abspath(__file__)),'scripts_sql\\etl_load_data\\')


# --- PARÁMETROS DB ---
host = "proyectofinalmiicc409.ckviii48ez1f.us-east-1.rds.amazonaws.com"
user = "postgres"
password = "admin_2025"
database = "transtats_bts"


engine = create_engine(f"postgresql+psycopg2://{user}:{password}@{host}:5432/{database}")




# --- FUNCIÓN PARA CARGAR DATA ---
def load_data_csv(ruta_archivos,archive_csv,):

    print("⏳ Iniciando carga de archivos CSV...\n")
    inicio_carga = time.time()

    #Leemos el archivo csv
    df=pd.read_csv(ruta_archivos + archive_csv, sep=",",keep_default_na=False)

    # Convertimos los nombres de las columnas a minúsculas
    df.columns = df.columns.str.lower()

    #Convertimos la columna fl_date a tipo fecha
    df["fl_date"] = pd.to_datetime(df["fl_date"], format="%m/%d/%Y %I:%M:%S %p")
    df["fl_date"] = df["fl_date"].dt.date


    # Lista de columnas numéricas (int)
    int_cols = [
        'year', 'quarter', 'month', 'day_of_week',
        'op_carrier_airline_id', 'op_carrier_fl_num',
        'origin_airport_id', 'origin_city_market_id',
        'dest_airport_id', 'dest_city_market_id',
        'crs_dep_time', 'dep_time', 'dep_delay',
        'crs_arr_time', 'arr_time', 'arr_delay',
        'cancelled', 'diverted',
        'crs_elapsed_time', 'actual_elapsed_time', 'air_time',
        'distance', 'carrier_delay', 'weather_delay', 'nas_delay',
        'first_dep_time', 'total_add_gtime', 'longest_add_gtime'
    ]

    # Convertir columnas numéricas
    for col in int_cols:
        # Reemplaza strings vacíos por 0 y convierte a int
        df[col] = df[col].replace('', 0)
        df[col] = pd.to_numeric(df[col], errors='coerce').fillna(0).astype(int)


    # Columnas de texto
    str_cols = [
        'op_unique_carrier', 'origin', 'origin_state_abr',
        'dest', 'dest_state_abr', 'cancellation_code'
    ]

    for col in str_cols:
        df[col] = df[col].astype(str)


    try:
        #Cargamos los archvivos a la db
        df.to_sql(name='staging_bts', con=engine, if_exists= 'replace', index=False)

        #Verificamos la carga
        print("✅✅ se cargo correctamenente el archivo: ", archive_csv , " en la tabla staging_bts")

        fin_carga = time.time()
        print(f"    ⏱ Tiempo de carga CSV → {fin_carga - inicio_carga:.2f} segundos\n")



    except Exception:
        print("❌ Error al cargar los datos del archivo:", archive_csv )





#---FUNCION PARA la TRASNFROMACION DE LA DATA----
def transform_data(ruta_query):

    print("⏳ Ejecutando script SQL de transformación...\n")
    inicio_sql = time.time()

    try:
        with engine.connect() as conn:
            with open(ruta_query + 'ETL_FactTable.sql', "r", encoding="utf-8") as file:
                sql_texto = file.read()  # leemos el .sql completo

            conn.execute(text(sql_texto))   # ejecutamos el script
            conn.commit()

        print("✅ Script SQL ejecutado correctamente")

        fin_sql = time.time()
        print(f"   ⏱ Tiempo del script SQL → {fin_sql - inicio_sql:.2f} segundos\n")

    except Exception as e:
        print("❌ Error al ejecutar el script SQL")
        print(e)







#---FUNCION PARA MOVER ARCHIVO A PROCESADOS----
def mover_archivo(nombre_archivo,carpeta_origen, carpeta_destino):
    # Construir rutas
    origen = os.path.join(carpeta_origen, nombre_archivo)
    destino = os.path.join(carpeta_destino, nombre_archivo)
    
    # Mover el archivo
    shutil.move(origen, destino)
    
    print(f"✅ Archivo movido: {nombre_archivo} → Carpeta procesados")










# -----------------------------
# ---------PASO DEL ETL-------
# -----------------------------

# ------------------------------------------------------------------------
# EXTRACCIÓN DE DATOS Y CARGA DE DATA A LA DB
# -------------------------------------------------------------------------
inicio_total = time.time()


#Indefificamos los nombres de los archivos para las dim's
archivos = os.listdir(ruta_archivos_carga)


for i in range(len(archivos)):
    #Obtenemos el archivo a ingestar cvs a ingestar en staging_zone
    archive_name = archivos[i]

    
    #Cargamos los archivos a la db
    load_data_csv(ruta_archivos_carga,archive_name)
    transform_data(ruta_script_sql)
    mover_archivo(archive_name,ruta_archivos_carga,ruta_archivos_procesados)




fin_total = time.time()
print(f"✅✅    ⏱ Tiempo total del ETL → {fin_total - inicio_total:.2f} segundos")
