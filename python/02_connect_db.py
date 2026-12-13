import os
import pandas as pd
from sqlalchemy import create_engine

pw = os.environ["PGPASSWORD"]
engine = create_engine(f"postgresql+psycopg://postgres:{pw}@localhost:5432/nhanes")

# file_name
files = {
    "DEMO.xpt": "demo_1999",
    "DEMO_B.xpt": "demo_2001",
    "DEMO_C.xpt": "demo_2003",
    "DEMO_D.xpt": "demo_2005",
    "dxx.xpt": "dxx_1999",
    "dxx_b.xpt": "dxx_2001",
    "dxx_c.xpt": "dxx_2003",
    "dxx_d.xpt": "dxx_2005",
}

for file_name, table_name in files.items():
    df = pd.read_sas(f"data_raw/{file_name}", format="xport")

    tiny = (df.abs() < 1e-10) & (df.abs() > 0)
    df[tiny] = 0

    df.columns = df.columns.str.lower()

    df.to_sql(table_name, engine, schema="raw", if_exists="replace", index=False)
    print(table_name, df.shape)