CREATE OR REPLACE TABLE keepcoding.masiva_lg AS
SELECT
  CAST(c.ivr_id AS STRING)                              AS calls_ivr_id,
  IF(COUNTIF(m.module_name = 'AVERIA_MASIVA') > 0, 1, 0) AS masiva_lg
FROM keepcoding.ivr_calls   AS c
LEFT JOIN keepcoding.ivr_modules AS m
  ON m.ivr_id = c.ivr_id
GROUP BY 1;
