# bakeops-dbt

[![dbt CI](https://github.com/aminul-portfolio/bakeops-dbt/actions/workflows/dbt-ci.yml/badge.svg)](https://github.com/aminul-portfolio/bakeops-dbt/actions/workflows/dbt-ci.yml)
![Python](https://img.shields.io/badge/Python-3.11-blue)
![dbt](https://img.shields.io/badge/dbt-core-orange)
![License](https://img.shields.io/badge/License-MIT-green)

A dbt and DuckDB analytics project that transforms BakeOps exported CSV data into tested product-performance marts.

## dbt CI and reviewer evidence

GitHub Actions runs **dbt CI** on every push and pull request to `main`. The workflow uses DuckDB with repo-local demo CSV fixtures from `ci_exports/`, loads them via `python load_bakeops_data.py`, then runs `dbt debug`, `dbt deps`, and `dbt build`.

`dbt build` covers **7 models** and **26 data tests**. This is local, reviewer-verifiable dbt Core evidence - not a cloud deployment claim.

## Why this exists

BakeOps Intelligence is a Django analytics project for bakery operations, product performance, and margin-aware decision support. This companion dbt project shows how the same exported BakeOps data can be transformed through a clean analytics engineering workflow.

The main business problem is that revenue-only ranking can hide weaker margin performance. The final mart preserves the key BakeOps finding: Birthday Classic ranks first by revenue but drops to fourth by waste-adjusted margin.

Upstream project:

- BakeOps Intelligence: https://github.com/aminul-portfolio/bakeops-intelligence

## Architecture

```text
BakeOps CSV exports (ci_exports/)
  -> DuckDB raw tables
    -> dbt sources
      -> staging models
        -> intermediate models
          -> mart models
```

## Model layers

| Layer | Models / Sources | Purpose |
|---|---|---|
| Sources | 11 raw BakeOps export tables | Declare raw DuckDB tables for dbt lineage |
| Staging | stg_orders, stg_order_items, stg_product_performance_snapshot | Clean, filter, cast, and standardise raw inputs |
| Intermediate | int_product_revenue, int_product_margins | Prepare reusable product revenue and margin logic |
| Marts | mart_product_performance, mart_rank_inversion | Provide reviewer-ready analytical outputs |

Materialisation pattern:

- staging models: views
- intermediate models: views
- mart models: tables

## Signature insight

The main mart, `mart_product_performance`, shows that Birthday Classic is the highest-revenue product, but it drops to rank 4 when evaluated by waste-adjusted margin.

| cake_name | revenue_rank | waste_adjusted_margin_rank | margin_rank_gap | has_rank_inversion |
|---|---:|---:|---:|---:|
| Birthday Classic | 1 | 4 | 3 | 1 |

This rank inversion suggests that revenue alone is not enough for product-performance decisions. Waste-adjusted margin provides a more realistic view of product quality from a business perspective.

## How to run

From the repository root:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python load_bakeops_data.py
cd bakeops_dbt
$env:DBT_PROFILES_DIR = (Get-Location).Path
dbt debug
dbt deps
dbt build
```

By default, `load_bakeops_data.py` reads demo fixtures from `ci_exports/`. Set `BAKEOPS_EXPORTS_PATH` to override the fixture directory.

## Reviewer verification

Windows PowerShell commands to reproduce the same dbt Core evidence locally:

```powershell
python load_bakeops_data.py
cd bakeops_dbt
$env:DBT_PROFILES_DIR = (Get-Location).Path
dbt debug
dbt deps
dbt build
```

Expected result: 7 models and 26 data tests pass with 0 errors.

## Tests

This project includes dbt data tests covering:

- not-null keys
- unique product and order grain checks
- accepted status values
- accepted rank-inversion flags
- accepted rank movement labels

Expected v1 result:

| Item | Expected |
|---|---:|
| dbt models | 7 |
| dbt data tests | 26 |
| dbt build errors | 0 |

Evidence files are available in:

```text
docs/sample_outputs/
```

Key evidence files:

- `dbt_build_output.txt`
- `dbt_test_output.txt`
- `mart_product_performance_output.md`
- `mart_rank_inversion_output.md`

## What this project does not claim

This repository is a **local DuckDB demo project** using seeded demo exports from `ci_exports/`.

It does not include or claim:

- cloud warehouse connectivity
- orchestration or scheduling
- dbt Cloud deployment
- production deployment
- Power BI Service refresh or auto-refresh
- external platforms, payment handling, or automated delivery workflow

## Acceptance criterion

A reviewer can run `dbt build`, see all tests pass, and confirm that `mart_product_performance` contains the Birthday Classic rank-inversion result.
