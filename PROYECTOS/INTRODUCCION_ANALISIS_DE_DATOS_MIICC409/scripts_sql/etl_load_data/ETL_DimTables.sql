
--1. INSERCCION DE DATOS A LA DIM_QUARTERS		
INSERT INTO dim_quarters (quarter_id, quarter_name)
SELECT 
    b.code,
    b.description
FROM dim_quarters a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_quarters
) b
ON a.quarter_id = b.code
WHERE a.quarter_id IS NULL;





--2. INSERCCION DE DATOS A LA DIM_MONTHS
INSERT INTO dim_months (month_id, month_name)
SELECT 
    b.code,
    b.description
FROM dim_months a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_months
) b
ON a.month_id = b.code
WHERE a.month_id IS NULL;	






--3. INSERCCION DE DATOS A LA DIM_WEEKDAYS
INSERT INTO dim_weekdays (weekday_id, weekday_name)
SELECT 
    b.code,
    b.description
FROM dim_weekdays a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_weekdays
) b
ON a.weekday_id = b.code
WHERE a.weekday_id IS NULL;





--4. INSERCCION DE DATOS A LA DIM_UNIQUE_CARRIERS
INSERT INTO dim_unique_carriers (unique_carrier_id, unique_carrier_name)
SELECT 
    b.code,
    b.description
FROM dim_unique_carriers a
RIGHT JOIN (
    SELECT  
        TRIM(CAST(code AS VARCHAR)) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_unique_carriers
) b
ON a.unique_carrier_id = b.code
WHERE a.unique_carrier_id IS NULL;








--5. INSERCCION DE DATOS A LA DIM_AIRLAINE_ID
INSERT INTO dim_airline_id (airline_id, airline_name)
SELECT 
    b.code,
    b.description
FROM dim_airline_id a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_airline_id
) b
ON a.airline_id = b.code
WHERE a.airline_id IS NULL;




--6. INSERCCION DE DATOS A LA DIM_AIRPORT_ID
INSERT INTO dim_airport_id (airport_id, airport_code)
SELECT 
    b.code,
    b.description
FROM dim_airport_id a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_airport_id
) b
ON a.airport_id = b.code
WHERE a.airport_id IS NULL;





--7. INSERCCION DE DATOS A LA DIM_AIRPORT
INSERT INTO dim_airport (cod_airport, name_airport)
SELECT 
    b.code,
    b.description
FROM dim_airport a
RIGHT JOIN (
    SELECT  
        TRIM(CAST(code AS VARCHAR)) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_airport
) b
ON a.cod_airport = b.code
WHERE a.cod_airport IS NULL;







--8. INSERCCION DE DATOS A LA DIM_CITY_MARKET
INSERT INTO dim_city_market (city_market_id, city_market_name)
SELECT 
    b.code,
    b.description
FROM dim_city_market a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_city_market_id
) b
ON a.city_market_id = b.code
WHERE a.city_market_id IS NULL;










--9. INSERCCION DE DATOS A LA DIM_STATE_ABR_AVIATION
INSERT INTO dim_state_abr_aviation (state_abr_id, state_abr_name)
SELECT 
    b.code,
    b.description
FROM dim_state_abr_aviation a
RIGHT JOIN (
    SELECT  
        TRIM(CAST(code AS VARCHAR)) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_state_abr_aviation
) b
ON a.state_abr_id = b.code
WHERE a.state_abr_id IS NULL;











-- 10. INSERCCION DE DATOS A LA DIM_YESNO_RESP
INSERT INTO dim_yesno_resp (yesno_id, yesno_name)
SELECT 
    b.code,
    b.description
FROM dim_yesno_resp a
RIGHT JOIN (
    SELECT  
        CAST(code AS INT) AS code,
        TRIM(CAST(description AS VARCHAR)) AS description
    FROM l_yesno_resp
) b
ON a.yesno_id = b.code
WHERE a.yesno_id IS NULL;










-- 11. INSERCCION DE DATOS A LA DIM_CANELLATION
INSERT INTO dim_cancellation (cancellation_id, cancellation_name)
SELECT 
    b.code,
    b.description
FROM dim_cancellation a
RIGHT JOIN (
    SELECT  
        TRIM(CAST(code AS VARCHAR)) AS code,
        CAST(description AS VARCHAR) AS description
    FROM l_cancellation
) b
ON a.cancellation_id = b.code
WHERE a.cancellation_id IS NULL;







--ELIMINACION DE LAS TABLAS TEMPORALES CREADAS
DROP TABLE IF EXISTS l_quarters;
DROP TABLE IF EXISTS l_months;
DROP TABLE IF EXISTS l_weekdays;
DROP TABLE IF EXISTS l_unique_carriers;
DROP TABLE IF EXISTS l_airline_id;
DROP TABLE IF EXISTS l_airport_id;
DROP TABLE IF EXISTS l_airport;
DROP TABLE IF EXISTS l_city_market_id;
DROP TABLE IF EXISTS l_state_abr_aviation;
DROP TABLE IF EXISTS l_yesno_resp;
DROP TABLE IF EXISTS l_cancellation;


























