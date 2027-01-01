#!/bin/bash
# Runs the whole pipeline from inside the container
set -e
cd /project
[ -f data/karnataka_mandi.csv ] || python3 scripts/gen_sample_data.py
bash scripts/01_load_hdfs.sh
hdfs dfs -rm -r -f /mandi/clean /mandi/pig_counts
pig -x mapreduce pig/clean.pig
echo "--- Pig counts ---"; hdfs dfs -cat /mandi/pig_counts/part-*
hive -f hive/02_create_tables.hql
bash scripts/03_run_analysis.sh
bash scripts/04_performance.sh
pip3 install -q pandas matplotlib && python3 scripts/05_charts.py
