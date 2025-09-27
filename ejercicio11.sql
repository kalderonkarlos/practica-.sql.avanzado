CREATE OR REPLACE TABLE keepcoding.repeated_phone_24h AS
SELECT
  CAST(c.ivr_id AS STRING)                                   AS calls_ivr_id,
  IF(COUNT(p.ivr_id) > 0, 1, 0)                              AS repeated_phone_24H,
  IF(COUNT(f.ivr_id) > 0, 1, 0)                              AS cause_recall_phone_24H
FROM keepcoding.ivr_calls AS c
LEFT JOIN keepcoding.ivr_calls AS p
  ON  p.phone_number = c.phone_number
  AND p.ivr_id <> c.ivr_id
  AND p.start_date >= TIMESTAMP_SUB(c.start_date, INTERVAL 24 HOUR)
  AND p.start_date <  c.start_date
LEFT JOIN keepcoding.ivr_calls AS f
  ON  f.phone_number = c.phone_number
  AND f.ivr_id <> c.ivr_id
  AND f.start_date >  c.start_date
  AND f.start_date <= TIMESTAMP_ADD(c.start_date, INTERVAL 24 HOUR)
GROUP BY calls_ivr_id;