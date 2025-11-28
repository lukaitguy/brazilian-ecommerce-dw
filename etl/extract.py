from pathlib import Path
import pandas as pd

DATA_DIR = Path("../data/raw")

def load_orders():
    return pd.read_csv(DATA_DIR / "olist_orders_dataset.csv")

def load_order_items():
    return pd.read_csv(DATA_DIR / "olist_order_items_dataset.csv")

def load_customers():
    return pd.read_csv(DATA_DIR / "olist_customers_dataset.csv")

def load_geolocation():
    return pd.read_csv(DATA_DIR / "olist_geolocation_dataset.csv")

def load_order_payments():
    return pd.read_csv(DATA_DIR / "olist_order_payments_dataset.csv")

def load_order_reviews():
    return pd.read_csv(DATA_DIR / "olist_order_reviews_dataset.csv")

def load_products():
    return pd.read_csv(DATA_DIR / "olist_products_dataset.csv")

def load_sellers():
    return pd.read_csv(DATA_DIR / "olist_sellers_dataset.csv")

def load_product_category_translation():
    return pd.read_csv(DATA_DIR / "product_category_name_translation.csv")