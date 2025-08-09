import argparse
import logging
import os
import re
from concurrent.futures import ThreadPoolExecutor

import requests

parser = argparse.ArgumentParser()
parser.add_argument('-db', '--database', type=str, required=True, help='database')
parser.add_argument('-q', '--queries', type=str, required=True, help='queries file or directory')

args = parser.parse_args()
database = args.database
queries = args.queries

clickhouse_host = 'localhost'
clickhouse_port = 8123,
clickhouse_user = 'default',
clickhouse_password = '',
clickhouse_database = database

def ck_query(sql, ip, port, user, pwd, db):
    return requests.post(
        url='http://{}:{}?max_execution_time=300'.format(ip, port),
        data=sql.encode('utf8'),
        headers={'X-ClickHouse-User': user, 'X-ClickHouse-Key': pwd, 'X-ClickHouse-Database': db},
    )

def execute_query(query, idx):
    print(f'query{idx}: start')
    try:
        res = ck_query(
            query,
            clickhouse_host,
            clickhouse_port,
            clickhouse_user,
            clickhouse_password,
            clickhouse_database
        )
        print(f'query{idx}: success')
        res_raw = [line.split('\t') for line in res.text.splitlines()]
        logging.info(f'query{idx}: res:\n{res.headers}\n{res_raw}')
    except Exception as e:
        print(f'query{idx}: failed: {e}')
        logging.error(f'query{idx}: failed:\n{None}\n{None}')

logging.basicConfig(
    filename=f'{database}.log',
    filemode='w',
    format='%(asctime)s [%(levelname)s] %(filename)s: %(message)s',
    level=logging.INFO
)

with ThreadPoolExecutor(max_workers=5) as executor:
    if os.path.isfile(queries):
        with open(queries) as f:
            for idx, query in enumerate(f.readlines()):
                # print(idx+1, query)
                executor.submit(execute_query, query, idx+1)
    else:
        p_idx = re.compile(r'\d+')
        directory = queries
        for idx, file_name in enumerate(os.listdir(directory)):
            matched = p_idx.search(file_name)
            if matched:
                idx = int(matched.group())-1
            file_path = os.path.join(directory, file_name)
            with open(file_path) as f:
                query = ' '.join(f.readlines()).split(';')[0]
                # print(idx+1, file_name, query)
                executor.submit(execute_query, query, idx+1)

print('done')
