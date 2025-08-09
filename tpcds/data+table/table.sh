#! /bin/bash

SQL_FILE=$1

if [ -z "$SQL_FILE" ]; then
    echo "Usage: $0 sql_file"
    exit 1
fi

clickhouse-client --multiquery < $SQL_FILE
