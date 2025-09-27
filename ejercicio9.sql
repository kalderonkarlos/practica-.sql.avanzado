CREATE OR REPLACE TABLE keepcoding.info_by_phone_lg AS
SELECT
  CAST(c.ivr_id AS STRING)                                         AS calls_ivr_id,
  IF(COUNTIF(s.step_name = 'CUSTOMERINFOBYPHONE.TX'
             AND s.step_result = 'OK') > 0, 1, 0)                  AS info_by_phone_lg
FROM keepcoding.ivr_calls AS c
LEFT JOIN keepcoding.ivr_steps AS s
  ON s.ivr_id = c.ivr_id
GROUP BY 1;