from pathlib import Path
import os
import pandas as pd
from sqlalchemy import create_engine, text

db_url = os.getenv("NEON_DBT_URL","postgresql://neondb_owner:npg_f6gXUSWjTr2o@ep-green-wave-aovqedr9-pooler.c-2.ap-southeast-1.aws.neon.tech/dbt?sslmode=require&channel_binding=require")
engine = create_engine(db_url)

folder_csv = Path(r"C:\\furqonmz\\data_engineer\\Data_Engineer\\Assignment_Day22_DBT\\raw")

csv_map = {
    "olist_customers_dataset.csv" : "customers",
    "olist_geolocation_dataset.csv" : "geolocation",
    "olist_order_items_dataset.csv" : "order_items",
    "olist_order_payments_dataset.csv" : "order_payments",
    "olist_order_reviews_dataset.csv" : "order_reviews",
    "olist_orders_dataset.csv" : "orders",
    "olist_products_dataset.csv" : "products",
    "olist_sellers_dataset.csv" : "sellers",
    "product_category_name_translation.csv" : "category_name_translation"
}

with engine.begin() as conn:
    conn.execute(text("CREATE SCHEMA IF NOT EXISTS raw;"))

for file_name, table_name in csv_map.items():
    file_path = folder_csv / file_name
    df = pd.read_csv(file_path)
    df.to_sql(table_name, engine, schema="raw", if_exists="replace", index=False, chunksize=5000)
    print(f"Loaded {file_name} -> raw.{table_name} ({len(df)} rows)")