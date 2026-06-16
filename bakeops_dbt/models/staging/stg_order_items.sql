{{ config(materialized='view') }}

-- Staging: order line items with typed and trimmed values
-- Grain: one row per cake per order

SELECT
    order_id,
    cake_id,
    TRIM(cake_name) AS cake_name,
    CAST(quantity AS INTEGER) AS quantity,
    CAST(line_total AS {{ dbt.type_float() }}) AS line_total
FROM {{ source('bakeops_raw', 'raw_fact_order_items') }}