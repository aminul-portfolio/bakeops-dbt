{{ config(materialized='view') }}

-- Staging: latest gold-layer snapshot per cake for workspace_id = 1
-- Grain: one row per cake_id

WITH latest AS (
    SELECT MAX(snapshot_date) AS snapshot_date
    FROM {{ source('bakeops_raw', 'raw_product_performance_snapshot') }}
    WHERE workspace_id = 1
)

SELECT
    pps.cake_id,
    TRIM(pps.cake_name) AS cake_name,
    pps.snapshot_date,
    CAST(pps.revenue AS {{ dbt.type_float() }}) AS revenue,
    CAST(pps.waste_cost AS {{ dbt.type_float() }}) AS waste_cost,
    CAST(pps.gross_margin AS {{ dbt.type_float() }}) AS gross_margin,
    CAST(pps.waste_adjusted_margin AS {{ dbt.type_float() }}) AS waste_adjusted_margin,
    CAST(pps.revenue_rank AS INTEGER) AS revenue_rank,
    CAST(pps.waste_adjusted_margin_rank AS INTEGER) AS waste_adjusted_margin_rank,
    pps.action_flag,
    pps.action_reason
FROM {{ source('bakeops_raw', 'raw_product_performance_snapshot') }} AS pps
WHERE pps.workspace_id = 1
  AND pps.snapshot_date = (SELECT snapshot_date FROM latest)