CREATE OR REPLACE TABLE keepcoding.info_by_dni_lg AS
SELECT
  CAST(ivr_id AS STRING)                         AS calls_ivr_id,
  IF(
    COUNTIF(step_name = 'CUSTOMERINFOBYDNI.TX'
           AND step_result = 'OK') > 0,
    1, 0
  ) AS info_by_dni_lg
FROM keepcoding.ivr_steps
GROUP BY 1;