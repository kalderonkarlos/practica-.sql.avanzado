CREATE OR REPLACE TABLE keepcoding.billing_account AS
SELECT
  CAST(c.ivr_id AS STRING) AS calls_ivr_id,
  d.billing_account_id
FROM keepcoding.ivr_calls AS c
LEFT JOIN (
  SELECT
    CAST(t.ivr_id AS STRING)  AS ivr_id,
    t.billing_account_id
  FROM (
    SELECT
      s.ivr_id,
      s.billing_account_id,
      ROW_NUMBER() OVER (
        PARTITION BY CAST(s.ivr_id AS STRING)
        ORDER BY s.step_sequence
      ) AS rn
    FROM keepcoding.ivr_steps AS s
    WHERE s.billing_account_id IS NOT NULL
      AND s.billing_account_id <> ''
  ) AS t
  WHERE t.rn = 1
) AS d
  ON d.ivr_id = CAST(c.ivr_id AS STRING);