CREATE OR REPLACE VIEW vw_flights_all AS
SELECT * FROM fact_transtats_bts_2013_2015
UNION ALL
SELECT * FROM fact_transtats_bts_2016_2018
UNION ALL
SELECT * FROM fact_transtats_bts_2019_2021
UNION ALL
SELECT * FROM fact_transtats_bts_2022_2023;

select * from vw_flights_all 
