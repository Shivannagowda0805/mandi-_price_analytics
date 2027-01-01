#!/bin/bash
# Step 6: same query on text table vs optimised table, 3 runs each, record seconds
OUT=/project/results/performance.csv
echo "query,table,run,seconds" > $OUT

declare -A Q
Q[avg_price_per_crop]="SELECT commodity, AVG(modal_price) FROM TABLE GROUP BY commodity"
Q[district_filter]="SELECT commodity, AVG(modal_price) FROM TABLE WHERE district='Gulbarga' GROUP BY commodity"
Q[crop_filter]="SELECT market, AVG(modal_price) FROM TABLE WHERE commodity='Tomato' GROUP BY market"
Q[volatility]="SELECT commodity, STDDEV_POP(modal_price)/AVG(modal_price) FROM TABLE GROUP BY commodity"

for qname in "${!Q[@]}"; do
  for tbl in mandi_text mandi_opt; do
    sql=${Q[$qname]//TABLE/mandi.$tbl}
    for run in 1 2 3; do
      s=$(date +%s.%N)
      hive -S -e "$sql" > /dev/null 2>&1
      e=$(date +%s.%N)
      t=$(echo "$e - $s" | bc)
      echo "$qname,$tbl,$run,$t" >> $OUT
      echo "$qname | $tbl | run $run | ${t}s"
    done
  done
done
