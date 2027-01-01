#!/bin/bash
# Step 5: run all HQL analysis queries, save results as CSV
mkdir -p /project/results
for q in /project/hive/queries/q*.hql; do
  name=$(basename "$q" .hql)
  echo "Running $name ..."
  hive -S --hiveconf hive.cli.print.header=true --hiveconf hive.resultset.use.unique.column.names=false -f "$q" 2>/dev/null | tr '\t' ',' > /project/results/$name.csv
done
ls -l /project/results
