# tpcds

## Data

[TPC-DS benchmark kit](https://github.com/gregrahn/tpcds-kit) is used to generate dataset and queries.

```sh
git clone https://github.com/gregrahn/tpcds-kit.git
cd tpcds-kit/tools
make
```

Upon compilation, this directory will contain two executable files: `dsdgen` and `dsqgen`.

### Dataset

`dsdgen`: Data generation tool.

- `cp dsdgen tpcds.idx ./build && cd build`
- Run `./dsdgen -s 10` to generate data. The `-s` parameter specifies the scale factor, which determines the size of the benchmark dataset. For example, `-s 10` generates a dataset of approximately 10GB (the actual size may vary slightly depending on table structure and data distribution).

### Queries

`dsqgen`: SQL query generation tool.

- `cp dsqgen ./build && cd build`
- Generating all 99 queries
  - To generate all 99 queries in a single file, run: `./dsqgen -DIRECTORY ../../query_templates -INPUT ../../query_templates/templates.lst -RNGSEED 1234`
    - `-DIRECTORY` specifies the directory where the templates (`*.tpl` files) are located.
    - `-INPUT` specifies the input file listing the query templates to use.
    - `-RNGSEED` specifies the random number generator seed, which determines the randomization of query constant parameters.
  - To generate each of the 99 queries in separate files (`1.sql`, `2.sql`, ..., `99.sql`), run: `python split_queries.py ./tpcds-kit/tools/build/query_0.sql`

> Note: Because different seeds may result in different data and queries, for reproducibility, it is recommended to save both the generated dataset and the queries, or fix the random parameters (e.g., the seed value) used during data and query generation to ensure reproducibility.

## Tables

Now create tables in ClickHouse. You can either use the original table definitions in `tpcds-kit/tools/tpcds.sql` or "tuned" table definitions with properly defined primary key indexes and LowCardinality-type column types where it makes sense.

The "tuned" DDLs of ClickHouse tables are available by the following link: <https://clickhouse.com/docs/getting-started/example-datasets/tpcds>.

> DDLs are from <https://clickhouse.com/docs/getting-started/example-datasets/tpcds>, and a backup is in the directory `./backup/create.sql`.

## References

- [TPC-DS](http://www.tpc.org/tpcds/)
- [TPC-DS (2012)](https://clickhouse.com/docs/zh/getting-started/example-datasets/tpcds)
- [tpcds-kit](https://github.com/gregrahn/tpcds-kit)
