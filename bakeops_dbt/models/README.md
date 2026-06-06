# dbt Models

This folder contains the dbt model layers for bakeops-dbt.

## Layer structure

sources -> staging -> intermediate -> marts

## Sources

The models/sources/sources.yml file declares the raw BakeOps export tables loaded into DuckDB.

## Staging models

- stg_orders
- stg_order_items
- stg_product_performance_snapshot

## Intermediate models

- int_product_revenue
- int_product_margins

## Mart models

- mart_product_performance
- mart_rank_inversion

## Grain

| model | grain |
|---|---|
| stg_orders | one row per paid order |
| stg_order_items | one row per cake per order |
| stg_product_performance_snapshot | one row per cake_id for the latest snapshot |
| int_product_revenue | one row per cake_id |
| int_product_margins | one row per cake_id |
| mart_product_performance | one row per cake_id |
| mart_rank_inversion | one row per cake_id where rank inversion exists |
