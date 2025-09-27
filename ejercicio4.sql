CREATE OR REPLACE TABLE keepcoding.vdn_aggregation AS
SELECT
  c.ivr_id AS calls_ivr_id,
  CASE
    WHEN UPPER(c.vdn_label) LIKE 'ATC%'  THEN 'FRONT'
    WHEN UPPER(c.vdn_label) LIKE 'TECH%' THEN 'TECH'
    WHEN UPPER(c.vdn_label) = 'ABSORPTION' THEN 'ABSORPTION'
    ELSE 'RESTO'
  END AS vdn_aggregation
FROM keepcoding.ivr_calls AS c;
