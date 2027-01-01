#!/bin/bash
service ssh start
[ -d /data/nn/current ] || hdfs namenode -format -force
start-dfs.sh
start-yarn.sh
hdfs dfsadmin -safemode wait
hdfs dfs -mkdir -p /tmp /user/hive/warehouse /user/root
hdfs dfs -chmod -R 777 /tmp /user/hive/warehouse
[ -d /opt/metastore_db ] || schematool -dbType derby -initSchema
echo "Hadoop, Hive and Pig are ready. Run 'jps' to check daemons."
exec bash
