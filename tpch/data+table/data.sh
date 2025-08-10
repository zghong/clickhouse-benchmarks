#! /bin/bash

DATABASE=$1

if [ -z "$DATABASE" ]; then
    echo "Usage: $0 database"
    exit 1
fi

clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.nation FORMAT CSV" < nation.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.region FORMAT CSV" < region.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.part FORMAT CSV" < part.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.supplier FORMAT CSV" < supplier.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.partsupp FORMAT CSV" < partsupp.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.customer FORMAT CSV" < customer.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.orders FORMAT CSV" < orders.tbl
clickhouse-client --format_csv_delimiter '|' --query "INSERT INTO $DATABASE.lineitem FORMAT CSV" < lineitem.tbl
