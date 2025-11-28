import pandas as pd
from . import extract

customers = extract.load_customers()

print(customers.head())
