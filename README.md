<div align="center">
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117,1c2128,0d1117&height=3" width="100%"/>
</div>

<br/>

<div align="center">
<img src="https://capsule-render.vercel.app/api?type=soft&color=0d1117&height=200&text=bakeops-dbt&fontSize=48&fontColor=e8d5a3&fontAlignY=44&desc=Analytics%20Engineering%20%C2%B7%20dbt%20%2B%20DuckDB%20%C2%B7%20v1.0.1&descSize=15&descAlignY=66&descColor=6b7280&animation=fadeIn" width="100%"/>
</div>

<br/>

<div align="center">

![dbt](https://img.shields.io/badge/dbt_Core-0d1117?style=for-the-badge&logo=dbt&logoColor=e8d5a3)&nbsp;
![DuckDB](https://img.shields.io/badge/DuckDB-0d1117?style=for-the-badge&logo=duckdb&logoColor=e8d5a3)&nbsp;
![Python](https://img.shields.io/badge/Python-0d1117?style=for-the-badge&logo=python&logoColor=e8d5a3)&nbsp;
![SQL](https://img.shields.io/badge/SQL-0d1117?style=for-the-badge&logo=postgresql&logoColor=e8d5a3)

</div>

<br/>

<div align="center">

![Models](https://img.shields.io/badge/7_models-1c2128?style=flat-square)&nbsp;
![Tests](https://img.shields.io/badge/26_tests-1c2128?style=flat-square)&nbsp;
![PASS](https://img.shields.io/badge/PASS=33_WARN=0_ERROR=0-e8d5a3?style=flat-square&color=1c2128&labelColor=0d1117)&nbsp;
![Release](https://img.shields.io/badge/v1.0.1-1c2128?style=flat-square)&nbsp;
![License](https://img.shields.io/badge/Portfolio_Project-1c2128?style=flat-square)

</div>

<br/><br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2001%20%2F%20What%20This%20Is&fontSize=20&fontColor=e8d5a3&fontAlign=12&fontAlignY=52&desc=dbt%20%2B%20DuckDB%20analytics%20engineering%20project%20%C2%B7%20staging%20%E2%86%92%20intermediate%20%E2%86%92%20mart&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

dbt + DuckDB analytics engineering project transforming **BakeOps Intelligence CSV exports** into tested, layered product-performance marts. Preserves the BakeOps signature insight end-to-end across three implementations:

```
BakeOps Intelligence (Django)  ──▶  SQL Evidence Layer  ──▶  bakeops-dbt (this repo)
```

**Local DuckDB only** — no cloud warehouse, no orchestration, no production deployment, no live customers.

<br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2002%20%2F%20Model%20Architecture&fontSize=20&fontColor=e8d5a3&fontAlign=13&fontAlignY=52&desc=Three-layer%20dbt%20architecture%20%C2%B7%20staging%20%E2%86%92%20intermediate%20%E2%86%92%20mart&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

<table width="100%">
<tr>
<td width="33%" valign="top" bgcolor="#0d1117">

**Staging Layer**

`stg_orders`
`stg_order_items`
`stg_product_performance_snapshot`

Clean · type-cast · deduplicate · validate source data

</td>
<td width="33%" valign="top" bgcolor="#161b22">

**Intermediate Layer**

`int_product_revenue`
`int_product_margins`

Join staging models · apply business logic · compute waste-adjusted margins

</td>
<td width="33%" valign="top" bgcolor="#0d1117">

**Mart Layer**

`mart_product_performance`
`mart_rank_inversion`

Curated, analyst-ready output · rank inversion detection · action flags

</td>
</tr>
</table>

<br/>

```
sources.yml          11 source declarations
schema.yml           26 data quality tests
load_bakeops_data.py DuckDB seed script
```

<br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2003%20%2F%20Signature%20Insight&fontSize=20&fontColor=e8d5a3&fontAlign=12&fontAlignY=52&desc=mart_rank_inversion%20%C2%B7%20revenue%20rank%20%231%20drops%20to%20margin%20rank%20%234&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

<table width="100%">
<tr>
<td width="50%" valign="top">

**The business question:**

> Does the best-selling product also deliver the strongest margin after waste is accounted for?

Birthday Classic ranks **#1 by revenue** across all products. After waste-adjusted margin is applied, it drops to **margin rank #4** — a gap of 3 positions.

This rank inversion is reproducible across three separate implementations: the Django app, the SQL evidence layer, and this dbt mart.

</td>
<td width="50%" valign="top">

**`mart_rank_inversion` — live output**

```sql
SELECT cake_name,
       revenue_rank,
       waste_adjusted_margin_rank,
       margin_rank_gap,
       has_rank_inversion,
       action_flag
FROM   mart_rank_inversion;
```

```
┌──────────────────┬──────────────┬───────────────────────────┐
│ cake_name        │ revenue_rank │ waste_adjusted_margin_rank │
├──────────────────┼──────────────┼───────────────────────────┤
│ Birthday Classic │      1       │             4              │
└──────────────────┴──────────────┴───────────────────────────┘

margin_rank_gap    →  3
rank_movement      → -3
has_rank_inversion →  1
action_flag        →  review
```

</td>
</tr>
</table>

<br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2004%20%2F%20Running%20Locally&fontSize=20&fontColor=e8d5a3&fontAlign=12&fontAlignY=52&desc=Clone%20%C2%B7%20install%20%C2%B7%20seed%20%C2%B7%20dbt%20build%20%C2%B7%20verify&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

```powershell
# 1. Clone and install
git clone https://github.com/aminul-portfolio/bakeops-dbt
cd bakeops-dbt
pip install dbt-duckdb

# 2. Seed the DuckDB database
python load_bakeops_data.py

# 3. Build all models and run all tests
dbt build

# Expected output
# PASS=33  WARN=0  ERROR=0
```

<br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2005%20%2F%20dbt%20Build%20Output&fontSize=20&fontColor=e8d5a3&fontAlign=12&fontAlignY=52&desc=All%207%20models%20%C2%B7%2026%20tests%20%C2%B7%20PASS=33%20WARN=0%20ERROR=0&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

```
Running with dbt-core==1.7.x
Found 7 models, 26 tests, 11 sources

✓ stg_orders                          [view created in 0.42s]
✓ stg_order_items                     [view created in 0.38s]
✓ stg_product_performance_snapshot    [view created in 0.51s]
✓ int_product_revenue                 [view created in 0.44s]
✓ int_product_margins                 [view created in 0.39s]
✓ mart_product_performance            [table created in 0.62s]
✓ mart_rank_inversion                 [table created in 0.58s]

Running 26 data quality tests...
✓ All 26 tests passed

Finished running 7 models, 26 tests
PASS=33  WARN=0  ERROR=0

Done. ✓
```

<br/>

<!------------------------------------------------------------------>
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117&height=68&text=%2006%20%2F%20Claim-Safety&fontSize=20&fontColor=e8d5a3&fontAlign=11&fontAlignY=52&desc=Evidence-based%20%C2%B7%20No%20overclaiming%20%C2%B7%20Reviewer-verifiable&descSize=12&descColor=6b7280&descAlign=50&descAlignY=78" width="100%"/>
<!------------------------------------------------------------------>

<br/>

| Boundary | Status |
|:---|:---|
| Data warehouse | Local DuckDB only — no Snowflake, no BigQuery, no Redshift |
| Orchestration | Not implemented — `dbt build` only |
| Production deployment | None |
| Live customers | None — not claimed |
| Data | Seeded demo data via `load_bakeops_data.py` |
| Test results | PASS=33 WARN=0 ERROR=0 — reproducible locally |

<br/><br/>

---

<div align="center">

[![Portfolio Site](https://img.shields.io/badge/◈_PORTFOLIO_SITE-e8d5a3?style=for-the-badge&logoColor=0d1117)](https://aminul-portfolio.github.io)&nbsp;&nbsp;
[![GitHub Profile](https://img.shields.io/badge/GITHUB_PROFILE-0d1117?style=for-the-badge&logo=github&logoColor=e8d5a3)](https://github.com/aminul-portfolio)&nbsp;&nbsp;
[![LinkedIn](https://img.shields.io/badge/LINKEDIN-0a66c2?style=for-the-badge&logo=linkedin&logoColor=ffffff)](https://www.linkedin.com/in/aminul-islam-a71a871a2)

</div>

<br/>

---

<div align="center">
<sub>Portfolio project · seeded demo data · local DuckDB · no cloud warehouse · no orchestration · no production deployment</sub>
</div>

<br/>

<div align="center">
<img src="https://capsule-render.vercel.app/api?type=rect&color=0d1117,1c2128,0d1117&height=3" width="100%"/>
</div>
