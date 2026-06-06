{{ config(materialized='view') }}

-- Intermediate: per-product revenue from operational facts
-- Grain: one row per cake_id

SELECT
    oi.cake_id,
    oi.cake_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.line_total) AS operational_revenue,
    COUNT(DISTINCT oi.order_id) AS distinct_orders
FROM {{ ref('stg_order_items') }} AS oi
INNER JOIN {{ ref('stg_orders') }} AS o
    ON o.order_id = oi.order_id
GROUP BY
    oi.cake_id,
    oi.cake_name