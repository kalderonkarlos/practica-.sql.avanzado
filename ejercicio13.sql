CREATE OR REPLACE FUNCTION `keepcoding.clean_integer`(x INT64)
AS (COALESCE(x, -999999));
