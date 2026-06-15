import os
from pathlib import Path

import duckdb

EXPORTS_DIR = Path(os.environ.get("BAKEOPS_EXPORTS_PATH", "ci_exports")).resolve()

TABLES = [
    "fact_orders",
    "fact_order_items",
    "fact_waste",
    "fact_production_batches",
    "dim_cake",
    "dim_ingredient",
    "dim_customer",
    "dim_occasion",
    "dim_collection",
    "daily_bakery_metrics",
    "product_performance_snapshot",
]

con = duckdb.connect("bakeops.duckdb")

for table in TABLES:
    csv_path = EXPORTS_DIR / f"{table}.csv"
    if not csv_path.is_file():
        raise FileNotFoundError(f"Expected CSV not found: {csv_path}")
    con.execute(
        f"CREATE OR REPLACE TABLE raw_{table} AS "
        f"SELECT * FROM read_csv_auto('{csv_path.as_posix()}')"
    )

print(con.execute("SHOW TABLES").fetchall())
