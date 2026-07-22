import duckdb

con = duckdb.connect("dev.duckdb")

tables = [
    "fct_order_items",
    "fct_orders",
    "dim_customer",
    "dim_product",
    "dim_seller",
    "dim_date"
]

for table in tables:
    con.execute(f"COPY {table} TO 'exports/{table}.csv' (HEADER, DELIMITER ',');")
    print(f"Exported {table}")

con.close()