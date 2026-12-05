import pandas as pd

df = pd.read_sas("data_raw/DEMO.xpt", format="xport")
# print(df.shape)
# print(df.head())
# print(df["SEQN"].is_unique)
# print(df["SEQN"].isna().sum())
tiny = (df.abs() < 1e-10) & (df.abs() > 0)
df[tiny] = 0
tiny = (df.abs() < 1e-10) & (df.abs() > 0)
print(tiny.sum())
print(tiny.sum().sum())
