-- ==========================================
-- 1️ Crear tablas subdivididas por años con FK
-- ==========================================

-- Tabla 2013–2015
CREATE TABLE IF NOT EXISTS fact_transtats_bts_2013_2015 (
    year INT,
    quarter INT,
    month INT,
    day_of_week INT,
    fl_date DATE,
    op_unique_carrier VARCHAR,
    op_carrier_airline_id INT,
    op_carrier_fl_num INT,
    origin_airport_id INT,
    origin_city_market_id INT,
    origin VARCHAR,
    origin_state_abr VARCHAR,
    dest_airport_id INT,
    dest_city_market_id INT,
    dest VARCHAR,
    dest_state_abr VARCHAR,
    crs_dep_time INT,
    dep_time INT,
    dep_delay INT,
    crs_arr_time INT,
    arr_time INT,
    arr_delay INT,
    cancelled INT,
    cancellation_code VARCHAR,
    diverted INT,
    crs_elapsed_time INT,
    actual_elapsed_time INT,
    air_time INT,
    distance INT,
    carrier_delay INT,
    weather_delay INT,
    nas_delay INT,
    first_dep_time INT,
    total_add_gtime INT,
    longest_add_gtime INT,

    -- FOREIGN KEYS
    CONSTRAINT fk_quarter_2013_2015 FOREIGN KEY (quarter) REFERENCES dim_quarters (quarter_id),
    CONSTRAINT fk_month_2013_2015 FOREIGN KEY (month) REFERENCES dim_months (month_id),
    CONSTRAINT fk_day_of_week_2013_2015 FOREIGN KEY (day_of_week) REFERENCES dim_weekdays (weekday_id),
    CONSTRAINT fk_op_unique_carrier_2013_2015 FOREIGN KEY (op_unique_carrier) REFERENCES dim_unique_carriers (unique_carrier_id),
    CONSTRAINT fk_op_carrier_airline_id_2013_2015 FOREIGN KEY (op_carrier_airline_id) REFERENCES dim_airline_id (airline_id),
    CONSTRAINT fk_origin_airport_id_2013_2015 FOREIGN KEY (origin_airport_id) REFERENCES dim_airport_id (airport_id),
    CONSTRAINT fk_origin_city_market_id_2013_2015 FOREIGN KEY (origin_city_market_id) REFERENCES dim_city_market (city_market_id),
    CONSTRAINT fk_origin_2013_2015 FOREIGN KEY (origin) REFERENCES dim_airport (cod_airport),
    CONSTRAINT fk_origin_state_abr_2013_2015 FOREIGN KEY (origin_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
    CONSTRAINT fk_dest_airport_id_2013_2015 FOREIGN KEY (dest_airport_id) REFERENCES dim_airport_id (airport_id),
    CONSTRAINT fk_dest_city_market_id_2013_2015 FOREIGN KEY (dest_city_market_id) REFERENCES dim_city_market (city_market_id),
    CONSTRAINT fk_dest_2013_2015 FOREIGN KEY (dest) REFERENCES dim_airport (cod_airport),
    CONSTRAINT fk_dest_state_abr_2013_2015 FOREIGN KEY (dest_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
    CONSTRAINT fk_cancelled_2013_2015 FOREIGN KEY (cancelled) REFERENCES dim_yesno_resp (yesno_id),
    CONSTRAINT fk_cancellation_code_2013_2015 FOREIGN KEY (cancellation_code) REFERENCES dim_cancellation (cancellation_id),
    CONSTRAINT fk_diverted_2013_2015 FOREIGN KEY (diverted) REFERENCES dim_yesno_resp (yesno_id)
);

-- Tabla 2016–2018
CREATE TABLE IF NOT EXISTS fact_transtats_bts_2016_2018 (LIKE fact_transtats_bts_2013_2015 INCLUDING ALL);
ALTER TABLE fact_transtats_bts_2016_2018
ADD CONSTRAINT fk_quarter_2016_2018 FOREIGN KEY (quarter) REFERENCES dim_quarters (quarter_id),
ADD CONSTRAINT fk_month_2016_2018 FOREIGN KEY (month) REFERENCES dim_months (month_id),
ADD CONSTRAINT fk_day_of_week_2016_2018 FOREIGN KEY (day_of_week) REFERENCES dim_weekdays (weekday_id),
ADD CONSTRAINT fk_op_unique_carrier_2016_2018 FOREIGN KEY (op_unique_carrier) REFERENCES dim_unique_carriers (unique_carrier_id),
ADD CONSTRAINT fk_op_carrier_airline_id_2016_2018 FOREIGN KEY (op_carrier_airline_id) REFERENCES dim_airline_id (airline_id),
ADD CONSTRAINT fk_origin_airport_id_2016_2018 FOREIGN KEY (origin_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_origin_city_market_id_2016_2018 FOREIGN KEY (origin_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_origin_2016_2018 FOREIGN KEY (origin) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_origin_state_abr_2016_2018 FOREIGN KEY (origin_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_dest_airport_id_2016_2018 FOREIGN KEY (dest_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_dest_city_market_id_2016_2018 FOREIGN KEY (dest_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_dest_2016_2018 FOREIGN KEY (dest) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_dest_state_abr_2016_2018 FOREIGN KEY (dest_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_cancelled_2016_2018 FOREIGN KEY (cancelled) REFERENCES dim_yesno_resp (yesno_id),
ADD CONSTRAINT fk_cancellation_code_2016_2018 FOREIGN KEY (cancellation_code) REFERENCES dim_cancellation (cancellation_id),
ADD CONSTRAINT fk_diverted_2016_2018 FOREIGN KEY (diverted) REFERENCES dim_yesno_resp (yesno_id);



-- Tabla 2019–2021
CREATE TABLE IF NOT EXISTS fact_transtats_bts_2019_2021 (LIKE fact_transtats_bts_2013_2015 INCLUDING ALL);
ALTER TABLE fact_transtats_bts_2019_2021
ADD CONSTRAINT fk_quarter_2019_2021 FOREIGN KEY (quarter) REFERENCES dim_quarters (quarter_id),
ADD CONSTRAINT fk_month_2019_2021 FOREIGN KEY (month) REFERENCES dim_months (month_id),
ADD CONSTRAINT fk_day_of_week_2019_2021 FOREIGN KEY (day_of_week) REFERENCES dim_weekdays (weekday_id),
ADD CONSTRAINT fk_op_unique_carrier_2019_2021 FOREIGN KEY (op_unique_carrier) REFERENCES dim_unique_carriers (unique_carrier_id),
ADD CONSTRAINT fk_op_carrier_airline_id_2019_2021 FOREIGN KEY (op_carrier_airline_id) REFERENCES dim_airline_id (airline_id),
ADD CONSTRAINT fk_origin_airport_id_2019_2021 FOREIGN KEY (origin_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_origin_city_market_id_2019_2021 FOREIGN KEY (origin_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_origin_2019_2021 FOREIGN KEY (origin) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_origin_state_abr_2019_2021 FOREIGN KEY (origin_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_dest_airport_id_2019_2021 FOREIGN KEY (dest_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_dest_city_market_id_2019_2021 FOREIGN KEY (dest_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_dest_2019_2021 FOREIGN KEY (dest) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_dest_state_abr_2019_2021 FOREIGN KEY (dest_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_cancelled_2019_2021 FOREIGN KEY (cancelled) REFERENCES dim_yesno_resp (yesno_id),
ADD CONSTRAINT fk_cancellation_code_2019_2021 FOREIGN KEY (cancellation_code) REFERENCES dim_cancellation (cancellation_id),
ADD CONSTRAINT fk_diverted_2019_2021 FOREIGN KEY (diverted) REFERENCES dim_yesno_resp (yesno_id);



-- Tabla 2022–2023
CREATE TABLE IF NOT EXISTS fact_transtats_bts_2022_2023 (LIKE fact_transtats_bts_2013_2015 INCLUDING ALL);
ALTER TABLE fact_transtats_bts_2022_2023
ADD CONSTRAINT fk_quarter_2022_2023 FOREIGN KEY (quarter) REFERENCES dim_quarters (quarter_id),
ADD CONSTRAINT fk_month_2022_2023 FOREIGN KEY (month) REFERENCES dim_months (month_id),
ADD CONSTRAINT fk_day_of_week_2022_2023 FOREIGN KEY (day_of_week) REFERENCES dim_weekdays (weekday_id),
ADD CONSTRAINT fk_op_unique_carrier_2022_2023 FOREIGN KEY (op_unique_carrier) REFERENCES dim_unique_carriers (unique_carrier_id),
ADD CONSTRAINT fk_op_carrier_airline_id_2022_2023 FOREIGN KEY (op_carrier_airline_id) REFERENCES dim_airline_id (airline_id),
ADD CONSTRAINT fk_origin_airport_id_2022_2023 FOREIGN KEY (origin_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_origin_city_market_id_2022_2023 FOREIGN KEY (origin_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_origin_2022_2023 FOREIGN KEY (origin) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_origin_state_abr_2022_2023 FOREIGN KEY (origin_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_dest_airport_id_2022_2023 FOREIGN KEY (dest_airport_id) REFERENCES dim_airport_id (airport_id),
ADD CONSTRAINT fk_dest_city_market_id_2022_2023 FOREIGN KEY (dest_city_market_id) REFERENCES dim_city_market (city_market_id),
ADD CONSTRAINT fk_dest_2022_2023 FOREIGN KEY (dest) REFERENCES dim_airport (cod_airport),
ADD CONSTRAINT fk_dest_state_abr_2022_2023 FOREIGN KEY (dest_state_abr) REFERENCES dim_state_abr_aviation (state_abr_id),
ADD CONSTRAINT fk_cancelled_2022_2023 FOREIGN KEY (cancelled) REFERENCES dim_yesno_resp (yesno_id),
ADD CONSTRAINT fk_cancellation_code_2022_2023 FOREIGN KEY (cancellation_code) REFERENCES dim_cancellation (cancellation_id),
ADD CONSTRAINT fk_diverted_2022_2023 FOREIGN KEY (diverted) REFERENCES dim_yesno_resp (yesno_id);




-- ==========================================
-- 3️ Crear índices esenciales
-- ==========================================

-- Tabla 2013–2015
CREATE INDEX IF NOT EXISTS idx_bts_2013_2015_year_month ON fact_transtats_bts_2013_2015 (year, month);
CREATE INDEX IF NOT EXISTS idx_bts_2013_2015_fl_date ON fact_transtats_bts_2013_2015 (fl_date);
CREATE INDEX IF NOT EXISTS idx_bts_2013_2015_op_unique_carrier ON fact_transtats_bts_2013_2015 (op_unique_carrier);

-- Tabla 2016–2018
CREATE INDEX IF NOT EXISTS idx_bts_2016_2018_year_month ON fact_transtats_bts_2016_2018 (year, month);
CREATE INDEX IF NOT EXISTS idx_bts_2016_2018_fl_date ON fact_transtats_bts_2016_2018 (fl_date);
CREATE INDEX IF NOT EXISTS idx_bts_2016_2018_op_unique_carrier ON fact_transtats_bts_2016_2018 (op_unique_carrier);

-- Tabla 2019–2021
CREATE INDEX IF NOT EXISTS idx_bts_2019_2021_year_month ON fact_transtats_bts_2019_2021 (year, month);
CREATE INDEX IF NOT EXISTS idx_bts_2019_2021_fl_date ON fact_transtats_bts_2019_2021 (fl_date);
CREATE INDEX IF NOT EXISTS idx_bts_2019_2021_op_unique_carrier ON fact_transtats_bts_2019_2021 (op_unique_carrier);

-- Tabla 2022–2023
CREATE INDEX IF NOT EXISTS idx_bts_2022_2023_year_month ON fact_transtats_bts_2022_2023 (year, month);
CREATE INDEX IF NOT EXISTS idx_bts_2022_2023_fl_date ON fact_transtats_bts_2022_2023 (fl_date);
CREATE INDEX IF NOT EXISTS idx_bts_2022_2023_op_unique_carrier ON fact_transtats_bts_2022_2023 (op_unique_carrier);


