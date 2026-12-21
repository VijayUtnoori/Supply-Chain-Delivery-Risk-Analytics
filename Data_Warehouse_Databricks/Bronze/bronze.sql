--CREATE 3 SCHEMAS
CREATE SCHEMA IF NOT EXISTS workspace.bronze;
CREATE SCHEMA IF NOT EXISTS workspace.silver;
CREATE SCHEMA IF NOT EXISTS workspace.gold;

--DROP EXISTING SCHEMAS
DROP SCHEMA IF EXISTS workspace.salesdb CASCADE;
DROP SCHEMA IF EXISTS workspace.supply_chain CASCADE;
DROP SCHEMA IF EXISTS workspace.supplychain CASCADE;

--Supply Chain Bronze Table
-- 1. Supply Chain Bronze Table (reloaded with ISO-8859-1 to fix symbols)
CREATE OR REPLACE TABLE workspace.bronze.data_co_supply_chain_dataset
USING DELTA
TBLPROPERTIES ('delta.columnMapping.mode' = 'name')
AS
SELECT
  *,
  current_timestamp() AS _ingested_at,
  '/Volumes/workspace/supplychain/mydata/DataCoSupplyChainDataset.csv' AS _source_table
FROM read_files(
  '/Volumes/workspace/supplychain/mydata/DataCoSupplyChainDataset.csv',
  format => 'csv',
  header => true,
  encoding => 'ISO-8859-1'
);

-- 2. Access Logs Bronze Table
CREATE OR REPLACE TABLE workspace.bronze.tokenized_access_logs
USING DELTA
TBLPROPERTIES ('delta.columnMapping.mode' = 'name')
AS
SELECT
  *,
  current_timestamp() AS _ingested_at,
  '/Volumes/workspace/supplychain/mydata/tokenized_access_logs.csv' AS _source_table
FROM read_files(
  '/Volumes/workspace/supplychain/mydata/tokenized_access_logs.csv',
  format => 'csv',
  header => true,
  encoding => 'ISO-8859-1'
);

--inspeact the data
SELECT COUNT(*) FROM workspace.bronze.data_co_supply_chain_dataset;
SELECT COUNT(*) FROM workspace.bronze.tokenized_access_logs



