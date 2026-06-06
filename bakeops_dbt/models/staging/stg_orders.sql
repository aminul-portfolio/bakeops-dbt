{{ config(materialized='view') }}

-- Staging: paid orders scoped to SweetCakes Bakery (workspace_id = 1)
-- Grain: one row per order

SELECT
    order_id,
    workspace_id,
    order_date,
    LOWER(TRIM(status)) AS status
FROM {{ source('bakeops_raw', 'raw_fact_orders') }}
WHERE workspace_id = 1
  AND LOWER(TRIM(status)) = 'paid'