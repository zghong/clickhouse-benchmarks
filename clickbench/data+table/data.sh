#! /bin/bash

DATABASE=$1

if [ -z "$DATABASE" ]; then
    echo "Usage: $0 database"
    exit 1
fi

clickhouse-client --query "INSERT INTO $DATABASE.hits FORMAT TSV" < hits.tsv
