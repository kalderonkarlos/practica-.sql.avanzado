CREATE OR REPLACE TABLE keepcoding.call_identification AS
SELECT
  CAST(c.ivr_id AS STRING)           AS calls_ivr_id,
  d.document_type,
  d.document_identification
FROM keepcoding.ivr_calls AS c
LEFT JOIN (
  SELECT
    CAST(s.ivr_id AS STRING)         AS ivr_id,
    s.document_type,
    s.document_identification,
    ROW_NUMBER() OVER (
      PARTITION BY CAST(s.ivr_id AS STRING)
      ORDER BY s.step_sequence
    ) AS rn
  FROM keepcoding.ivr_steps AS s
  WHERE s.document_type IS NOT NULL AND s.document_type <> ''
    AND s.document_identification IS NOT NULL AND s.document_identification <> ''
) AS d
  ON d.ivr_id = CAST(c.ivr_id AS STRING)
WHERE d.rn = 1;
