import os
import pandas as pd
from sqlalchemy import create_engine

pw = os.environ["PGPASSWORD"]
engine = create_engine(f"postgresql+psycopg://postgres:{pw}@localhost:5432/nhanes")

files = {
    "NHANES_1999_2000_MORT_2019_PUBLIC.dat": "mort_1999",
    "NHANES_2001_2002_MORT_2019_PUBLIC.dat": "mort_2001",
    "NHANES_2003_2004_MORT_2019_PUBLIC.dat": "mort_2003",
    "NHANES_2005_2006_MORT_2019_PUBLIC.dat": "mort_2005"}

for file_name, table_name in files.items():
    
    df=pd.read_fwf(f"data_raw/{file_name}", 
    colspecs=[(0,6),(14,15),(15,16),(16,19),(19,20),(20,21),(42,45),(45,48)],
    names=["seqn", "eligstat", "mortstat", "ucod_leading", "diabetes", "hyperten", "permth_int", "permth_exm"],
    na_values=[".",""] )
    
    df.to_sql(table_name, engine, schema="raw", if_exists="replace", index=False)
    print(table_name, df.shape)