import pandas as pd
import time
from sqlalchemy import create_engine
import os

# ----------------------------
# 1. Conexión a la base
# ----------------------------
host = "proyectofinalmiicc409.ckviii48ez1f.us-east-1.rds.amazonaws.com"
database = "transtats_bts"
user = "postgres"
password = "admin_2025"
port = 5432

print("Creando conexión a PostgreSQL...")
engine = create_engine(f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{database}")

# ----------------------------
# 2. Años a exportar (AJUSTA ESTO)
# ----------------------------
YEARS = [2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023] 

# ----------------------------
# 3. Query base (con filtro por año)
# ----------------------------
BASE_QUERY = """
SELECT
    f.year,
    f.quarter,
    q.quarter_name,
    f.month,
    m.month_name,
    f.day_of_week,
    w.weekday_name,
    f.fl_date,
    f.op_unique_carrier,
    uc.unique_carrier_name,
    f.op_carrier_airline_id,
    al.airline_name,
    f.origin_airport_id,
    ao.airport_code   AS origin_airport_code,
    f.origin_city_market_id,
    cm_o.city_market_name AS origin_city,
    f.origin,
    f.origin_state_abr,
    st_o.state_abr_name    AS origin_state_name,
    f.dest_airport_id,
    ad.airport_code   AS dest_airport_code,
    f.dest_city_market_id,
    cm_d.city_market_name AS dest_city,
    f.dest,
    f.dest_state_abr,
    st_d.state_abr_name    AS dest_state_name,
    f.cancelled,
    f.cancellation_code,
    can.cancellation_name,
    f.diverted,
    f.crs_dep_time,
    f.dep_time,
    NULLIF(f.dep_delay, 9999) AS dep_delay,
    f.crs_arr_time,
    f.arr_time,
    NULLIF(f.arr_delay, 9999) AS arr_delay,
    f.crs_elapsed_time,
    f.actual_elapsed_time,
    f.air_time,
    f.distance,
    f.carrier_delay,
    f.weather_delay,
    f.nas_delay,
    f.first_dep_time,
    f.total_add_gtime,
    f.longest_add_gtime
FROM vw_flights_all f
LEFT JOIN dim_months             m    ON f.month               = m.month_id
LEFT JOIN dim_weekdays           w    ON f.day_of_week         = w.weekday_id
LEFT JOIN dim_quarters           q    ON f.quarter             = q.quarter_id
LEFT JOIN dim_unique_carriers    uc   ON f.op_unique_carrier   = uc.unique_carrier_id
LEFT JOIN dim_airline_id         al   ON f.op_carrier_airline_id = al.airline_id
LEFT JOIN dim_airport_id         ao   ON f.origin_airport_id   = ao.airport_id
LEFT JOIN dim_airport_id         ad   ON f.dest_airport_id     = ad.airport_id
LEFT JOIN dim_city_market        cm_o ON f.origin_city_market_id = cm_o.city_market_id
LEFT JOIN dim_city_market        cm_d ON f.dest_city_market_id   = cm_d.city_market_id
LEFT JOIN dim_state_abr_aviation st_o ON f.origin_state_abr    = st_o.state_abr_id
LEFT JOIN dim_state_abr_aviation st_d ON f.dest_state_abr      = st_d.state_abr_id
LEFT JOIN dim_cancellation       can  ON f.cancellation_code   = can.cancellation_id
WHERE f.distance > 0
  AND f.year = {year}
"""


COLS_DROP = [
    "quarter_name",
    "month_name",
    "weekday_name",
    "origin_city_market_id",
    "dest_city_market_id",
    "origin_state_name",
    "dest_state_name"
]


NUM_COLS = [
    "dep_delay", "arr_delay",
    "crs_elapsed_time", "actual_elapsed_time",
    "air_time", "distance",
    "carrier_delay", "weather_delay", "nas_delay",
    "total_add_gtime", "longest_add_gtime",
    "crs_dep_time", "dep_time", "crs_arr_time", "arr_time", "first_dep_time"
]

for year in YEARS:
    print(f"\n==============================")
    print(f"Procesando año {year}...")
    print(f"==============================")

    query = BASE_QUERY.format(year=year)

    start_time = time.time()

    # leemos por chunks para no matar la RAM
    chunks = pd.read_sql(query, engine, chunksize=50000)

    output_path =   os.path.join(os.path.dirname(os.path.abspath(__file__)), f"flights_{year}_clean.csv")
    first_chunk = True

    total_rows = 0

    for i, chunk in enumerate(chunks, start=1):
        # --- limpieza básica por chunk ---

        # convertir fecha
        if "fl_date" in chunk.columns:
            chunk["fl_date"] = pd.to_datetime(chunk["fl_date"], errors="coerce")

        # asegurar numéricos
        for col in NUM_COLS:
            if col in chunk.columns:
                chunk[col] = pd.to_numeric(chunk[col], errors="coerce")

        # quitar columnas redundantes si existen
        cols_to_drop_now = [c for c in COLS_DROP if c in chunk.columns]
        if cols_to_drop_now:
            chunk = chunk.drop(columns=cols_to_drop_now)

        # contar filas
        total_rows += len(chunk)

        # escribir/añadir al CSV del año
        chunk.to_csv(
            output_path,
            mode="w" if first_chunk else "a",
            index=False,
            header=first_chunk,
            encoding="utf-8"
        )
        elapsed = time.time() - start_time
        print(f"Año {year} - chunk {i} exportado | filas acumuladas: {total_rows} | tiempo: {round(elapsed, 2)} seg")
        first_chunk = False

    print(f"\nAño {year} terminado.")
    print(f"Filas totales año {year}: {total_rows}")
    print(f"CSV generado en: {output_path}")

print("\nProceso COMPLETO finalizado. ✅")
