CREATE OR REPLACE TABLE keepcoding.ivr_summary AS
WITH base AS (
  SELECT
    CAST(c.calls_ivr_id AS STRING)           AS calls_ivr_id,
    MAX(c.calls_phone_number)                AS phone_number,
    MAX(c.calls_ivr_result)                  AS ivr_result,
    MAX(c.calls_start_date)                  AS start_date,
    MAX(c.calls_end_date)                    AS end_date,
    MAX(c.calls_total_duration)              AS total_duration,
    MAX(c.calls_customer_segment)            AS customer_segment,
    MAX(c.calls_ivr_language)                AS ivr_language,
    MAX(c.calls_steps_module)                AS steps_module,
    MAX(c.calls_module_aggregation)          AS module_aggregation
  FROM keepcoding.ivr_detail c
  GROUP BY 1
)
SELECT
  b.calls_ivr_id                            AS ivr_id,
  b.phone_number,
  b.ivr_result,
  v.vdn_aggregation,
  b.start_date,
  b.end_date,
  b.total_duration,
  b.customer_segment,
  b.ivr_language,
  b.steps_module,
  b.module_aggregation,
  ci.document_type,
  ci.document_identification,
  cp.customer_phone,
  ba.billing_account_id,
  m.masiva_lg,
  ip.info_by_phone_lg,
  idn.info_by_dni_lg,
  r.repeated_phone_24H,
  r.cause_recall_phone_24H
FROM base b
LEFT JOIN keepcoding.vdn_aggregation      v
  ON CAST(v.calls_ivr_id  AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.call_identification  ci
  ON CAST(ci.calls_ivr_id AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.customer_phone       cp
  ON CAST(cp.calls_ivr_id AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.billing_account      ba
  ON CAST(ba.calls_ivr_id AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.masiva_lg            m
  ON CAST(m.calls_ivr_id  AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.info_by_phone_lg     ip
  ON CAST(ip.calls_ivr_id AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.info_by_dni_lg       idn
  ON CAST(idn.calls_ivr_id AS STRING) = b.calls_ivr_id
LEFT JOIN keepcoding.repeated_phone_24h   r
  ON CAST(r.calls_ivr_id  AS STRING) = b.calls_ivr_id;
