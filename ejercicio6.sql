CREATE OR REPLACE TABLE keepcoding.customer_phone AS
SELECT
  CAST(c.ivr_id AS STRING) AS calls_ivr_id,
  d.customer_phone
FROM keepcoding.ivr_calls AS c
LEFT JOIN (
  SELECT
    ivr_id,
    customer_phone
  FROM (
    SELECT
      CAST(s.ivr_id AS STRING) AS ivr_id,
      s.customer_phone,
      ROW_NUMBER() OVER (
        PARTITION BY CAST(s.ivr_id AS STRING)
        ORDER BY s.step_sequence
      ) AS rn
    FROM keepcoding.ivr_steps AS s
    WHERE s.customer_phone IS NOT NULL
      AND s.customer_phone <> ''
  )
  WHERE rn = 1
) AS d
  ON d.ivr_id = CAST(c.ivr_id AS STRING);