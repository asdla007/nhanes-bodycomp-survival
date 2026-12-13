import os
import pandas as pd
from sqlalchemy import create_engine


pw = os.environ["PGPASSWORD"]
engine = create_engine(f"postgresql+psycopg://postgres:{pw}@localhost:5432/nhanes")


files = {
    "bmx_1999": "data_raw/BMX.XPT",
    "bmx_2001": "data_raw/BMX_B.XPT",
    "bmx_2003": "data_raw/BMX_C.XPT",
    "bmx_2005": "data_raw/BMX_D.XPT",
}

for table, path in files.items():
    df = pd.read_sas(path, format="xport")
    df.columns = df.columns.str.lower()          # 열 이름 소문자
    num = df.select_dtypes("number").columns
    df[num] = df[num].mask(df[num].abs() < 1e-70, 0)  # SAS 0 → 5.4e-79 교정
    df.to_sql(table, engine, schema="raw", if_exists="replace", index=False)
    print(table, df.shape)