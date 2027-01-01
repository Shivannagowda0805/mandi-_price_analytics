-- Step 4: Hive tables
CREATE DATABASE IF NOT EXISTS mandi;
USE mandi;

-- (a) plain external text table on the cleaned Pig output
DROP TABLE IF EXISTS mandi_text;
CREATE EXTERNAL TABLE mandi_text (
  state STRING, district STRING, market STRING, commodity STRING, variety STRING,
  arrival_date STRING, min_price DOUBLE, max_price DOUBLE, modal_price DOUBLE)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/mandi/clean';

-- (b) optimised table: partitioned by district, bucketed by commodity, RCFile
DROP TABLE IF EXISTS mandi_opt;
CREATE TABLE mandi_opt (
  state STRING, market STRING, commodity STRING, variety STRING,
  arrival_date STRING, min_price DOUBLE, max_price DOUBLE, modal_price DOUBLE)
PARTITIONED BY (district STRING)
CLUSTERED BY (commodity) INTO 4 BUCKETS
STORED AS RCFILE;

SET hive.exec.dynamic.partition=true;
SET hive.exec.dynamic.partition.mode=nonstrict;
SET hive.exec.max.dynamic.partitions=2000;
SET hive.exec.max.dynamic.partitions.pernode=2000;
SET hive.enforce.bucketing=true;

INSERT OVERWRITE TABLE mandi_opt PARTITION (district)
SELECT state, market, commodity, variety, arrival_date, min_price, max_price, modal_price, district
FROM mandi_text;

SELECT COUNT(*) AS text_rows FROM mandi_text;
SELECT COUNT(*) AS opt_rows  FROM mandi_opt;
SHOW PARTITIONS mandi_opt;
