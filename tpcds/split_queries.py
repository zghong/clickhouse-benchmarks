import re
import sys

sys.argv
if len(sys.argv) < 2:
    print("Usage: python split_queries.py <query_file.sql>")
    exit(1)

with open(sys.argv[1], 'r', encoding='utf-8') as infile:
    out = None
    for line in infile:
        start = re.match(r"-- start query\s+(\d+)", line)
        end = re.match(r"-- end query\s+(\d+)", line)
        if start:
            query_num = start.group(1)
            if out: out.close()
            out = open(f"{query_num}.sql", "w", encoding='utf-8')
            out.write(line)
        elif end:
            if out:
                out.write(line)
                out.close()
                out = None
        elif out:
            out.write(line)
