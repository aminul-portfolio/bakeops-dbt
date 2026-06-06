{{ config(materialized='view') }}

-- Intermediate: join operational revenue against gold-layer margin snapshot
-- Grain: one row per cake_id

SELECT
    ipr.cake_id,
    ipr.cake_name,
    ipr.units_sold,
    ipr.operational_revenue,
    ipr.distinct_orders,
    pps.revenue AS snapshot_revenue,
    pps.waste_cost,
    pps.gross_margin,
    pps.waste_adjusted_margin,
    pps.revenue_rank,
    pps.waste_adjusted_margin_rank,
    pps.action_flag,
    pps.action_reason
FROM {{ ref('int_product_revenue') }} AS ipr
LEFT JOIN {{ ref('stg_product_performance_snapshot') }} AS pps
    ON pps.cake_id = ipr.cake_id