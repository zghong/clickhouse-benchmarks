DROP DATABASE IF EXISTS tpch_dis ON CLUSTER default sync;
CREATE DATABASE tpch_dis ON CLUSTER default;
USE tpch_dis;

SET default_table_engine = 'ReplicatedMergeTree';

CREATE TABLE nation_local on cluster default (
    n_nationkey  Int32,
    n_name       String,
    n_regionkey  Int32,
    n_comment    String)
ORDER BY (n_nationkey);
CREATE TABLE nation ON CLUSTER default AS nation_local
ENGINE=Distributed('default', 'tpch_dis', 'nation_local', rand());

CREATE TABLE region_local on cluster default (
    r_regionkey  Int32,
    r_name       String,
    r_comment    String)
ORDER BY (r_regionkey);
CREATE TABLE region ON CLUSTER default AS region_local
ENGINE=Distributed('default', 'tpch_dis', 'region_local', rand());

CREATE TABLE part_local on cluster default (
    p_partkey     Int32,
    p_name        String,
    p_mfgr        String,
    p_brand       String,
    p_type        String,
    p_size        Int32,
    p_container   String,
    p_retailprice Decimal(15,2),
    p_comment     String)
ORDER BY (p_partkey);
CREATE TABLE part ON CLUSTER default AS part_local
ENGINE=Distributed('default', 'tpch_dis', 'part_local', rand());

CREATE TABLE supplier_local on cluster default (
    s_suppkey     Int32,
    s_name        String,
    s_address     String,
    s_nationkey   Int32,
    s_phone       String,
    s_acctbal     Decimal(15,2),
    s_comment     String)
ORDER BY (s_suppkey);
CREATE TABLE supplier ON CLUSTER default AS supplier_local
ENGINE=Distributed('default', 'tpch_dis', 'supplier_local', rand());

CREATE TABLE partsupp_local on cluster default (
    ps_partkey     Int32,
    ps_suppkey     Int32,
    ps_availqty    Int32,
    ps_supplycost  Decimal(15,2),
    ps_comment     String)
ORDER BY (ps_partkey, ps_suppkey);
CREATE TABLE partsupp ON CLUSTER default AS partsupp_local
ENGINE=Distributed('default', 'tpch_dis', 'partsupp_local', rand());

CREATE TABLE customer_local on cluster default (
    c_custkey     Int32,
    c_name        String,
    c_address     String,
    c_nationkey   Int32,
    c_phone       String,
    c_acctbal     Decimal(15,2),
    c_mktsegment  String,
    c_comment     String)
ORDER BY (c_custkey);
CREATE TABLE customer ON CLUSTER default AS customer_local
ENGINE=Distributed('default', 'tpch_dis', 'customer_local', rand());

CREATE TABLE orders_local on cluster default (
    o_orderkey       Int32,
    o_custkey        Int32,
    o_orderstatus    String,
    o_totalprice     Decimal(15,2),
    o_orderdate      Date,
    o_orderpriority  String,
    o_clerk          String,
    o_shippriority   Int32,
    o_comment        String)
ORDER BY (o_orderkey);
-- The following is an alternative order key which is not compliant with the official TPC-H rules but recommended by sec. 4.5 in
-- "Quantifying TPC-H Choke Points and Their Optimizations":
-- ORDER BY (o_orderdate, o_orderkey);
CREATE TABLE orders ON CLUSTER default AS orders_local
ENGINE=Distributed('default', 'tpch_dis', 'orders_local', rand());

CREATE TABLE lineitem_local on cluster default (
    l_orderkey       Int32,
    l_partkey        Int32,
    l_suppkey        Int32,
    l_linenumber     Int32,
    l_quantity       Decimal(15,2),
    l_extendedprice  Decimal(15,2),
    l_discount       Decimal(15,2),
    l_tax            Decimal(15,2),
    l_returnflag     String,
    l_linestatus     String,
    l_shipdate       Date,
    l_commitdate     Date,
    l_receiptdate    Date,
    l_shipinstruct   String,
    l_shipmode       String,
    l_comment        String)
ORDER BY (l_orderkey, l_linenumber);
-- The following is an alternative order key which is not compliant with the official TPC-H rules but recommended by sec. 4.5 in
-- "Quantifying TPC-H Choke Points and Their Optimizations":
-- ORDER BY (l_shipdate, l_orderkey, l_linenumber);
CREATE TABLE lineitem ON CLUSTER default AS lineitem_local
ENGINE=Distributed('default', 'tpch_dis', 'lineitem_local', rand());

create view revenue0 on cluster default as
    select
        l_suppkey as supplier_no,
        sum(l_extendedprice * (1 - l_discount)) as total_revenue
    from
        lineitem
    where
        l_shipdate >= date '1993-09-01'
        and l_shipdate < date '1993-09-01' + interval '3' month
    group by
        l_suppkey;