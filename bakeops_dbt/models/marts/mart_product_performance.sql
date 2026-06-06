{{ config(materialized='table') }}

-- Mart: product performance with rank-inversion analysis
-- Mirrors the final SELECT in docs/sql/06_dbt_ready_mart_query.sql
-- Grain: one row per cake_id

SELECT
    cake_id,
    cake_name,
    units_sold,
    distinct_orders,
    operational_revenue,
    snapshot_revenue,
    gross_margin,
    waste_cost,
    waste_adjusted_margin,
    revenue_rank,
    waste_adjusted_margin_rank,
    waste_adjusted_margin_rank - revenue_rank AS margin_rank_gap,
    revenue_rank - waste_adjusted_margin_rank AS rank_movement,
    CASE
        WHEN waste_adjusted_margin_rank > revenue_rank
            THEN 'margin_weaker_than_revenue_suggests'
        WHEN waste_adjusted_margin_rank < revenue_rank
            THEN 'margin_stronger_than_revenue_suggests'
        ELSE 'ranks_aligned'
    END AS rank_movement_label,
    CASE
        WHEN waste_adjusted_margin_rank > revenue_rank THEN 1
        ELSE 0
    END AS has_rank_inversion,
    action_flag,
    action_reason
FROM {{ ref('int_product_margins') }}
ORDER BY revenue_rank