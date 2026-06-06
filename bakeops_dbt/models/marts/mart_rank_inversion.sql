{{ config(materialized='table') }}

-- Mart: filter to products where revenue rank exceeds margin rank
-- Grain: one row per cake_id with rank inversion

SELECT *
FROM {{ ref('mart_product_performance') }}
WHERE has_rank_inversion = 1
ORDER BY margin_rank_gap DESC