#!/bin/bash

mkdir -p sales-pipeline/{incoming,processed,rejected,logs}

cat > sales-pipeline/incoming/sales_2026-10-01.csv <<'CSV'
order_id,customer_id,country,amount,status
1001,501,FI,125.40,paid
1002,502,DE,73.10,failed
1003,501,FI,14.90,paid
1004,503,SE,200.00,paid
1005,504,FI,89.50,paid
CSV

cat > sales-pipeline/incoming/sales_2026-10-02.csv <<'CSV'
order_id,customer_id,country,amount,status
1006,505,DE,45.00,paid
1007,506,FI,129.90,paid
1008,507,SE,18.20,failed
1009,508,EE,67.40,paid
CSV

cat > sales-pipeline/incoming/sales_2026-10-03.csv <<'CSV'
id,customer,country,total,state
1010,509,FI,45.00,paid
1011,510,DE,38.90,paid
CSV

touch sales-pipeline/incoming/sales_2026-10-04.csv

cat > sales-pipeline/incoming/sales_2026-10-05.csv <<'CSV'
order_id,customer_id,country,amount,status
CSV

cat > "sales-pipeline/incoming/sales bonus.csv" <<'CSV'
order_id,customer_id,country,amount,status
1012,511,FI,500.00,paid
1013,512,NO,175.00,paid
CSV

cat > sales-pipeline/incoming/README.txt <<'TXT'
Files exported from the sales system. Only CSV files must be processed.
TXT

echo "Synthetic dataset created."
