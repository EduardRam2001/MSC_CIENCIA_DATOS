--CREACION DE LA TABLAS DIMENESIONES

-- 1. dim_quarters
CREATE TABLE IF NOT EXISTS dim_quarters (
    quarter_id INT PRIMARY KEY,
    quarter_name VARCHAR
);



-- 2. dim_months
CREATE TABLE IF NOT EXISTS dim_months (
    month_id INT PRIMARY KEY,
    month_name VARCHAR
);




-- 3. dim_weekdays
CREATE TABLE IF NOT EXISTS dim_weekdays (
    weekday_id INT PRIMARY KEY,
    weekday_name VARCHAR
);



-- 4. dim_unique_carriers
CREATE TABLE IF NOT EXISTS dim_unique_carriers (
    unique_carrier_id VARCHAR PRIMARY KEY,
    unique_carrier_name VARCHAR
);




-- 5. dim_airline_id
CREATE TABLE IF NOT EXISTS dim_airline_id (
    airline_id INT PRIMARY KEY,
    airline_name VARCHAR
);




-- 6. dim_airport_id
CREATE TABLE IF NOT EXISTS dim_airport_id (
    airport_id INT PRIMARY KEY,
    airport_code VARCHAR
);



-- 7. dim_airport
CREATE TABLE IF NOT EXISTS dim_airport (
    cod_airport VARCHAR PRIMARY KEY,
    name_airport VARCHAR
);




-- 8. dim_city_market
CREATE TABLE IF NOT EXISTS dim_city_market (
    city_market_id INT PRIMARY KEY,
    city_market_name VARCHAR
);



-- 9. dim_state_abr_aviation
CREATE TABLE IF NOT EXISTS dim_state_abr_aviation (
    state_abr_id VARCHAR PRIMARY KEY,
    state_abr_name VARCHAR
);



-- 10. dim_yesno_resp
CREATE TABLE IF NOT EXISTS dim_yesno_resp (
    yesno_id INT PRIMARY KEY,
    yesno_name VARCHAR
);



-- 11. dim_cancellation
CREATE TABLE IF NOT EXISTS dim_cancellation (
    cancellation_id VARCHAR PRIMARY KEY,
    cancellation_name VARCHAR
);

