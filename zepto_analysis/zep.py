import pandas as pd
import os
from sqlalchemy import create_engine
engine = create_engine('mysql+pymysql://root:123456789@localhost/Zepto')
file = "zepto_v2.csv"   
df = pd.read_csv(file, encoding='latin1')

def ingest_db(df,table_name,engine):
    df.to_sql(table_name, con =engine , if_exists='replace' ,index=False)

ingest_db(df,file[:-4],engine)