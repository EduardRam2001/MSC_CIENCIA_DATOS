import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

# ============================
# 1. CONEXIÓN A POSTGRES
# ============================
host = "proyectofinalmiicc409.ckviii48ez1f.us-east-1.rds.amazonaws.com"
database = "transtats_bts"
user = "postgres"
password = "admin_2025"
port = 5432

engine = create_engine(
    f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{database}"
)

def run_query(query: str) -> pd.DataFrame:
    """Ejecuta un query SQL y devuelve un DataFrame."""
    return pd.read_sql(query, engine)


# ============================
# 2. GRÁFICA 1
#    Top 10 aerolíneas por cantidad de vuelos
# ============================
q1 = """
SELECT airline_name, COUNT(*) AS flights
FROM vw_flights_clean
GROUP BY airline_name
ORDER BY flights DESC
LIMIT 10;
"""
df1 = run_query(q1)

plt.figure(figsize=(10, 5))
plt.bar(df1["airline_name"], df1["flights"])
plt.title("Top 10 aerolíneas por cantidad de vuelos")
plt.xlabel("Aerolínea")
plt.ylabel("Cantidad de vuelos")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()
plt.show()


# ============================
# 3. GRÁFICA 2
#    Retraso promedio de llegada por mes y año
# ============================
q2 = """
SELECT year, month, AVG(arr_delay) AS avg_arr_delay
FROM vw_flights_clean
GROUP BY year, month
ORDER BY year, month;
"""
df2 = run_query(q2)

plt.figure(figsize=(12, 6))
for year, sub in df2.groupby("year"):
    plt.plot(sub["month"], sub["avg_arr_delay"], marker="o", label=str(year))

plt.title("Retraso promedio de llegada por mes y año")
plt.xlabel("Mes")
plt.ylabel("Retraso promedio (min)")
plt.legend(title="Año", ncol=3)
plt.tight_layout()
plt.show()


# ============================
# 4. GRÁFICA 3
#    Vuelos por día de la semana
# ============================
q3 = """
SELECT day_of_week, COUNT(*) AS flights
FROM vw_flights_clean
GROUP BY day_of_week
ORDER BY day_of_week;
"""
df3 = run_query(q3)

plt.figure(figsize=(8, 4))
plt.bar(df3["day_of_week"], df3["flights"])
plt.title("Vuelos por día de la semana")
plt.xlabel("Día de la semana")
plt.ylabel("Cantidad de vuelos")
plt.tight_layout()
plt.show()


# ============================
# 5. GRÁFICA 4
#    Retraso promedio de llegada por día de la semana
# ============================
q4 = """
SELECT day_of_week, AVG(arr_delay) AS avg_arr_delay
FROM vw_flights_clean
GROUP BY day_of_week
ORDER BY day_of_week;
"""
df4 = run_query(q4)

plt.figure(figsize=(8, 4))
plt.bar(df4["day_of_week"], df4["avg_arr_delay"])
plt.title("Retraso promedio de llegada por día de la semana")
plt.xlabel("Día de la semana")
plt.ylabel("Retraso promedio (min)")
plt.tight_layout()
plt.show()


# ============================
# 6. GRÁFICA 5
#    Cancelaciones por aerolínea (Top 10)
# ============================
q5 = """
SELECT airline_name, COUNT(*) AS cancelled_flights
FROM vw_flights_clean
WHERE cancelled = 1
GROUP BY airline_name
ORDER BY cancelled_flights DESC
LIMIT 10;
"""
df5 = run_query(q5)

plt.figure(figsize=(10, 5))
plt.bar(df5["airline_name"], df5["cancelled_flights"])
plt.title("Vuelos cancelados por aerolínea (Top 10)")
plt.xlabel("Aerolínea")
plt.ylabel("Vuelos cancelados")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()
plt.show()


# ============================
# 7. GRÁFICA 6
#    Causas de cancelación
# ============================
q6 = """
SELECT cancellation_code, cancellation_name, COUNT(*) AS total
FROM vw_flights_clean
WHERE cancelled = 1
GROUP BY cancellation_code, cancellation_name
ORDER BY total DESC;
"""
df6 = run_query(q6)

plt.figure(figsize=(8, 4))
plt.bar(df6["cancellation_code"], df6["total"])
plt.title("Frecuencia de causas de cancelación")
plt.xlabel("Código de cancelación")
plt.ylabel("Cantidad de vuelos cancelados")
plt.tight_layout()
plt.show()


# ============================
# 8. GRÁFICA 7
#    Retraso promedio por aeropuerto de origen (Top 10 con más retraso)
# ============================
q7 = """
SELECT origin_airport_code, AVG(arr_delay) AS avg_arr_delay
FROM vw_flights_clean
GROUP BY origin_airport_code
HAVING COUNT(*) > 10000
ORDER BY avg_arr_delay DESC
LIMIT 10;
"""
df7 = run_query(q7)

plt.figure(figsize=(10, 5))
plt.bar(df7["origin_airport_code"], df7["avg_arr_delay"])
plt.title("Top 10 aeropuertos origen con mayor retraso promedio")
plt.xlabel("Aeropuerto origen")
plt.ylabel("Retraso promedio (min)")
plt.tight_layout()
plt.show()


# ============================
# 9. GRÁFICA 8
#    Retraso promedio por segmento de distancia (bins)
# ============================
q8 = """
SELECT
    width_bucket(distance, 0, 3000, 10) AS distance_bin,
    AVG(arr_delay) AS avg_arr_delay
FROM vw_flights_clean
WHERE distance BETWEEN 0 AND 3000
GROUP BY distance_bin
ORDER BY distance_bin;
"""
df8 = run_query(q8)

plt.figure(figsize=(10, 5))
plt.plot(df8["distance_bin"], df8["avg_arr_delay"], marker="o")
plt.title("Retraso promedio por segmento de distancia (0–3000 millas)")
plt.xlabel("Bin de distancia (1=corto … 10=largo)")
plt.ylabel("Retraso promedio (min)")
plt.tight_layout()
plt.show()


# ============================
# 10. GRÁFICA 9
#     Serie de tiempo: número de vuelos por mes
# ============================
q9 = """
SELECT
    year,
    month,
    COUNT(*) AS flights
FROM vw_flights_clean
GROUP BY year, month
ORDER BY year, month;
"""
df9 = run_query(q9)

df9["year_month"] = df9["year"].astype(str) + "-" + df9["month"].astype(str).str.zfill(2)

plt.figure(figsize=(12, 5))
plt.plot(df9["year_month"], df9["flights"])
plt.title("Número de vuelos por mes (2013–2023)")
plt.xlabel("Año-Mes")
plt.ylabel("Cantidad de vuelos")
plt.xticks(rotation=90)
plt.tight_layout()
plt.show()


# ============================
# 11. GRÁFICA 10
#     Distribución de distancias (por bins calculados en SQL)
# ============================
q10 = """
SELECT
    width_bucket(distance, 0, 3000, 30) AS distance_bin,
    COUNT(*) AS freq
FROM vw_flights_clean
WHERE distance BETWEEN 0 AND 3000
GROUP BY distance_bin
ORDER BY distance_bin;
"""
df10 = run_query(q10)

plt.figure(figsize=(10, 5))
plt.bar(df10["distance_bin"], df10["freq"])
plt.title("Distribución de distancias (0–3000 millas, 30 bins)")
plt.xlabel("Bin de distancia")
plt.ylabel("Cantidad de vuelos")
plt.tight_layout()
plt.show()
