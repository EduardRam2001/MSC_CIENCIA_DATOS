from sqlalchemy import create_engine, text
import os

host = "proyectofinalmiicc409.ckviii48ez1f.us-east-1.rds.amazonaws.com"
database = "transtats_bts"
user = "postgres"
password = "admin_2025"
port = 5432

engine = create_engine(f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{database}")
ruta_script_sql = os.path.join(os.path.dirname(os.path.abspath(__file__)),'scripts_sql\\')

# -------- SQL de la vista --------
crear_vista_sql = text("""
CREATE OR REPLACE VIEW public.vw_flights_clean AS
SELECT
    f.year,
    f.quarter,
    f.month,
    f.day_of_week,
    f.fl_date::date AS fl_date,

    -- aerolinea
    f.op_unique_carrier,
    uc.unique_carrier_name,
    f.op_carrier_airline_id,
    al.airline_name,

    -- origen
    f.origin_airport_id,
    ao.airport_code   AS origin_airport_code,
    cm_o.city_market_name AS origin_city,
    f.origin,
    f.origin_state_abr,

    -- destino
    f.dest_airport_id,
    ad.airport_code   AS dest_airport_code,
    cm_d.city_market_name AS dest_city,
    f.dest,
    f.dest_state_abr,

    -- estado del vuelo
    f.cancelled,
    f.cancellation_code,
    can.cancellation_name,
    f.diverted,

    -- tiempos y retrasos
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
  AND f.year BETWEEN 2013 AND 2023;
""")

# -------- Ejecutar creación --------
with engine.connect() as conn:
    conn.execute(crear_vista_sql)
    conn.commit()

print("Vista vw_flights_clean creada exitosamente 🚀")
