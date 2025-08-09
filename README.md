# clickhouse-benchmarks: ClickHouse Performance Benchmark

There are some [ClickHouse](https://github.com/ClickHouse/ClickHouse) performance benchmarks, including ClickBench, TPC-H, and TPC-DS, to facilitate comparative evaluation of ClickHouse under various scenarios.

## Benchmark Overview

### 1. ClickBench

- **Number of queries**: 43
- **Data model**: Wide/simple flat tables (event/log style)
- **Pros**:
  - Very easy to set up and use
  - Fast for comparing OLAP query performance
- **Cons**:
  - Limited scenarios (primarily wide-table analytics)
  - Lacks complex multi-table joins
  - Does not test ETL or transactional workloads

### 2. TPC-H

- **Number of queries**: 22
- **Data model**: Relational, star schema (fact and dimension tables, shallow hierarchy)
- **Pros**:
  - Industry standard; widely recognized and trusted
  - Includes complex analytical queries
  - Suitable for OLAP systems and SQL optimization
- **Cons**:
  - Data and schema are somewhat idealized
  - Does not test ETL or concurrent workloads
  - Less representative of modern, highly-denormalized data warehouses

### 3. TPC-DS

- **Number of queries**: 99
- **Data model**: Snowflake schema (multiple fact tables, deeply nested dimensions)
- **Pros**:
  - Realistic, complex business scenarios
  - Covers a broad range of queries (reporting, analytics, ETL)
  - Supports concurrent/mixed workloads
- **Cons**:
  - Setup and data generation are complex
  - Requires significant resources
  - Large and time-consuming query set

## Usage

- Each dataset contains the following directories:
  - `backup`: Original table DDLs and queries.
  - `data+table`: Table DDLs for local and distributed tables in ClickHouse, as well as tools for table creation and data import.
  - `README.md`: Instructions on how to generate data and query statements, for TPC-H and TPC-DS.
- Use the methods described in `README.md` to obtain data and query statements.
- Use the `table.sh` script in `data+table` to create tables in ClickHouse, and use the `data.sh` script to import data.
- Use `run.py` to run tests and obtain results.

## References

- [ClickBench](https://github.com/ClickHouse/ClickBench)
- [TPC-H](http://www.tpc.org/tpch/)
- [TPC-DS](http://www.tpc.org/tpcds/)
