# bakeops-dbt

![Python](https://img.shields.io/badge/Python-3.11-blue)
![dbt](https://img.shields.io/badge/dbt-core-orange)
![License](https://img.shields.io/badge/License-MIT-green)

A dbt and DuckDB analytics project that transforms BakeOps exported CSV data into tested product-performance marts.

## What this project demonstrates

This project demonstrates how BakeOps Intelligence exported data can be transformed into a structured analytics layer using dbt and DuckDB.

Upstream project:

- BakeOps Intelligence: https://github.com/aminul-portfolio/bakeops-intelligence

The dbt project preserves the BakeOps signature insight:

| cake_name | revenue_rank | waste_adjusted_margin_rank | margin_rank_gap | has_rank_inversion |
|---|---:|---:|---:|---:|
| Birthday Classic | 1 | 4 | 3 | 1 |

## Architecture

BakeOps CSV exports -> DuckDB raw tables -> dbt sources -> staging models -> intermediate models -> marts

## Model layers

Sources:
- raw_fact_orders
- raw_fact_order_items
- raw_product_performance_snapshot
- eight supporting BakeOps export tables

Staging:
- stg_orders
- stg_order_items
- stg_product_performance_snapshot

Intermediate:
- int_product_revenue
- int_product_margins

Marts:
- mart_product_performance
- mart_rank_inversion

## Signature insight

The main mart, mart_product_performance, shows that Birthday Classic is the highest-revenue product, but it drops to rank 4 when evaluated by waste-adjusted margin.

| metric | value |
|---|---:|
| revenue_rank | 1 |
| waste_adjusted_margin_rank | 4 |
| margin_rank_gap | 3 |
| has_rank_inversion | 1 |

## How to run

From the repository root:

1. Create and activate a virtual environment.
2. Install requirements.
3. Run load_bakeops_data.py.
4. Change into the dbt project folder.
5. Run dbt debug.
6. Run dbt build.

PowerShell command sequence:

python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python load_bakeops_data.py
cd bakeops_dbt
dbt debug
dbt build

The local DuckDB file must be created from the BakeOps exported CSV files before running dbt models.

## Tests

This project includes dbt data tests covering:

- not-null keys
- unique product and order grain checks
- accepted status values
- accepted rank-inversion flags
- accepted rank movement labels

Expected v1 result:

| item | expected |
|---|---:|
| dbt models | 7 |
| dbt data tests | 26 |
| dbt build errors | 0 |

## What this project does not claim

This repository is a local dbt and DuckDB analytics project using seeded demo exports.

It does not include:

- external platforms
- scheduling tools
- deployed app functionality
- payment handling
- automated delivery workflow

## Acceptance criterion

A reviewer can run dbt build, see all tests pass, and confirm that mart_product_performance contains:

| cake_name | revenue_rank | waste_adjusted_margin_rank |
|---|---:|---:|
| Birthday Classic | 1 | 4 |
