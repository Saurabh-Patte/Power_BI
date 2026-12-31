# Fabric notebook source 

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "af3eff72-e1be-465a-955e-da4a557d2b9e",
# META       "default_lakehouse_name": "LKHS_AdventureWorks_Silver",
# META       "default_lakehouse_workspace_id": "8982f8dc-796c-4e25-b92d-10667228352d",
# META       "known_lakehouses": [
# META         {
# META           "id": "af3eff72-e1be-465a-955e-da4a557d2b9e"
# META         }
# META       ]
# META     }
# META   }
# META }

# MARKDOWN ********************

# #### _**<mark> Silver Layer Transformation - PySpark Notebook</mark>**_

# MARKDOWN ********************

# <mark>**##Read Data**</mark>

# MARKDOWN ********************

# <mark>**Read all Tables in one go:**</mark>
# Use Dictionary to save all table's info. (Read all tables into a dictionary)--

# CELL ********************

tables = spark.sql("SHOW TABLES IN dbo")

all_dfs = {}


for row in tables.collect():
    table_name = row.tableName
    all_dfs[table_name] = spark.read.table(f"dbo.{table_name}")

print(all_dfs.keys())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# <mark>_**Query Any table from dfs**_</mark>

# CELL ********************

all_dfs["Calendar"].show(5)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# <mark>_**Read tables Separately:**_</mark> 

# CELL ********************

Calendar_df = spark.read.table("dbo.Calendar")
Customers_df = spark.read.table("dbo.Customers")
Merge_df = spark.read.table("dbo.Merge")
Product_Categories_df = spark.read.table("dbo.Product_Categories")
Product_Subcategories_df = spark.read.table("dbo.Product_Subcategories")
Products_df = spark.read.table("dbo.Products")
Returns_df = spark.read.table("dbo.Returns")
Sales_2016_df = spark.read.table("dbo.Sales_2016")
Sales_2017_df = spark.read.table("dbo.Sales_2017")
Territories_df = spark.read.table("dbo.Territories")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#test the dataframes by showing the first 5 rows of each dataframe
print(Calendar_df.show(5))
print(Customers_df.show(5))
print(Products_df.show(5))
print(Sales_2016_df.show(5))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# <mark>_**Read from SQL:**_</mark>

# CELL ********************

SQL_Calendar_df = spark.sql("SELECT * FROM dbo.Calendar")
SQL_Customers_df = spark.sql("SELECT * FROM dbo.Customers")
SQL_Merge_df = spark.sql("SELECT * FROM dbo.Merge")
SQL_Product_Categories_df = spark.sql("SELECT * FROM dbo.Product_Categories")
SQL_Product_Subcategories_df = spark.sql("SELECT * FROM dbo.Product_Subcategories")
SQL_Products_df = spark.sql("SELECT * FROM dbo.Products")
SQL_Returns_df = spark.sql("SELECT * FROM dbo.Returns")
SQL_Sales_2016_df = spark.sql("SELECT * FROM dbo.Sales_2016")
SQL_Sales_2017_df = spark.sql("SELECT * FROM dbo.Sales_2017")
SQL_Territories_df = spark.sql("SELECT * FROM dbo.Territories")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

SQL_Calendar_df.show(5)
print(SQL_Customers_df.show(5))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************

# <mark>_**Reading Customer data and apply Transformation and Write the Data**_</mark>

# CELL ********************

# Import Imp Libraries
from pyspark.sql.functions import *
from pyspark.sql.types import *

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Customers_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# add new column as full name:
Customers_df1 = Customers_df.withColumn("FullName",concat(col('Prefix'), lit(" "), col("FirstName"),lit(" "), col("LastName")))
display(Customers_df1)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

## with the column EmailAddress extract the domain after @ using indexing
from pyspark.sql.functions import split, col
Customers_df1 = Customers_df1.withColumn("Domain",split(col("EmailAddress"), "@").getItem(1))
display(Customers_df1)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
