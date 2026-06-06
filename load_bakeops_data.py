import duckdb

con = duckdb.connect('bakeops.duckdb')
exports_path = 'G:/projects/workflow_tools/bakeops_main_closure_worktree/exports'

tables = [
    'fact_orders', 'fact_order_items', 'fact_waste', 'fact_production_batches',
    'dim_cake', 'dim_ingredient', 'dim_customer', 'dim_occasion', 'dim_collection',
    'daily_bakery_metrics', 'product_performance_snapshot'
]

for t in tables:
    con.execute(
        f"CREATE OR REPLACE TABLE raw_{t} AS "
        f"SELECT * FROM read_csv_auto('{exports_path}/{t}.csv')"
    )

print(con.execute("SHOW TABLES").fetchall())
