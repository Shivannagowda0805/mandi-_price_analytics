#!/bin/bash
# Step 2: store raw data in HDFS
hdfs dfs -mkdir -p /mandi/raw
hdfs dfs -put -f /project/data/karnataka_mandi.csv /mandi/raw/
echo "--- files in HDFS ---";   hdfs dfs -ls -h /mandi/raw
echo "--- space used ---";      hdfs dfs -du -h /mandi
echo "--- block report ---";    hdfs fsck /mandi/raw -files -blocks | tail -15
