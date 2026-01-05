# JO-Bench Results - 2026-01-05 08:46:56 UTC

## Test Environment

- **Test Date**: 2026-01-05 08:46:56 UTC
- **PostgreSQL Version**: PostgreSQL 17.7 on x86_64-pc-linux-gnu, compiled by gcc (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0, 64-bit
- **PostgreSQL Commit**: [`498b163`](https://github.com/postgres/postgres/commit/498b163a161e2a545a327ae5604682d5e00f3dfa)
- **Extension Commit**: [`b8084b7`](https://github.com/danolivo/pg_track_optimizer/commit/b8084b74c6f01ffd63d693b4ba397c81032b964c)
- **Test Configuration**: Two-pass testing (Pass 1: no extra indexes, Pass 2: with [extra indexes](Extra-Indexing))

## Top Queries by Error Metrics (Pass 2 - with extra indexes)

This table shows queries that appear in the top 10 for **all** error metrics (avg_avg, rms_avg, twa_avg, and wca_avg). These are the queries with consistently poor estimation across all criteria.

**Note**: These results are from **Pass 2** (with extra indexes). Pass 1 results (without extra indexes) are available as a separate artifact for comparison.

```
       queryid        |        query        |      avg_avg       |      avg_min       |      avg_max       | avg_cnt | avg_dev |      rms_avg      |      rms_min      |      rms_max      | rms_cnt | rms_dev |      twa_avg       |      twa_min       |      twa_max       | twa_cnt | twa_dev |      wca_avg       |      wca_min       |      wca_max       | wca_cnt | wca_dev | blks_avg | blks_min | blks_max | blks_cnt | blks_dev | local_avg | local_min | local_max | local_cnt | local_dev |      time_avg      |      time_min      |      time_max      | time_cnt | time_dev | nexecs 
----------------------+---------------------+--------------------+--------------------+--------------------+---------+---------+-------------------+-------------------+-------------------+---------+---------+--------------------+--------------------+--------------------+---------+---------+--------------------+--------------------+--------------------+---------+---------+----------+----------+----------+----------+----------+-----------+-----------+-----------+-----------+-----------+--------------------+--------------------+--------------------+----------+----------+--------
  8437282107574130241 | /* 30c.sql */      +|  4.359102859145962 |  4.359102859145962 |  4.359102859145962 |       1 |       0 |   5.8899415915841 |   5.8899415915841 |   5.8899415915841 |       1 |       0 | 3.2398477848846947 | 3.2398477848846947 | 3.2398477848846947 |       1 |       0 |  2.414943192616484 |  2.414943192616484 |  2.414943192616484 |       1 |       0 |   722892 |   722892 |   722892 |        1 |        0 |         0 |         0 |         0 |         1 |         0 |         1847.42648 |         1847.42648 |         1847.42648 |        1 |        0 |      1
                      | SELECT MIN(mi.info  |                    |                    |                    |         |         |                   |                   |                   |         |         |                    |                    |                    |         |         |                    |                    |                    |         |         |          |          |          |          |          |           |           |           |           |           |                    |                    |                    |          |          | 
 -8317260399803614106 | /* 28c.sql */      +|  4.079845880842323 |  4.079845880842323 |  4.079845880842323 |       1 |       0 | 5.627265131876999 | 5.627265131876999 | 5.627265131876999 |       1 |       0 | 2.5223767744985977 | 2.5223767744985977 | 2.5223767744985977 |       1 |       0 | 2.6557445715994024 | 2.6557445715994024 | 2.6557445715994024 |       1 |       0 |   571397 |   571397 |   571397 |        1 |        0 |         0 |         0 |         0 |         1 |         0 | 1504.3664290000002 | 1504.3664290000002 | 1504.3664290000002 |        1 |        0 |      1
                      | SELECT MIN(cn.name  |                    |                    |                    |         |         |                   |                   |                   |         |         |                    |                    |                    |         |         |                    |                    |                    |         |         |          |          |          |          |          |           |           |           |           |           |                    |                    |                    |          |          | 
 -1799126654562256384 | /* 29c.sql */      +|   3.74741054539309 |   3.74741054539309 |   3.74741054539309 |       1 |       0 | 5.084514930715469 | 5.084514930715469 | 5.084514930715469 |       1 |       0 |  2.608963959332465 |  2.608963959332465 |  2.608963959332465 |       1 |       0 | 2.9566252034453764 | 2.9566252034453764 | 2.9566252034453764 |       1 |       0 |   839372 |   839372 |   839372 |        1 |        0 |         0 |         0 |         0 |         1 |         0 |        2266.215031 |        2266.215031 |        2266.215031 |        1 |        0 |      1
                      | SELECT MIN(chn.nam  |                    |                    |                    |         |         |                   |                   |                   |         |         |                    |                    |                    |         |         |                    |                    |                    |         |         |          |          |          |          |          |           |           |           |           |           |                    |                    |                    |          |          | 
  3901602676749870732 | /* 7c.sql */       +| 3.6393059224370092 | 3.6393059224370092 | 3.6393059224370092 |       1 |       0 | 5.031894875597709 | 5.031894875597709 | 5.031894875597709 |       1 |       0 | 2.2084622668457907 | 2.2084622668457907 | 2.2084622668457907 |       1 |       0 | 2.6244573119976295 | 2.6244573119976295 | 2.6244573119976295 |       1 |       0 |  4687182 |  4687182 |  4687182 |        1 |        0 |         0 |         0 |         0 |         1 |         0 |          4391.1508 |          4391.1508 |          4391.1508 |        1 |        0 |      1
                      | SELECT MIN(n.name)  |                    |                    |                    |         |         |                   |                   |                   |         |         |                    |                    |                    |         |         |                    |                    |                    |         |         |          |          |          |          |          |           |           |           |           |           |                    |                    |                    |          |          | 
(4 rows)
```

## Column Description

The results above include the following metrics for each query:
- **queryid**: Internal PostgreSQL query identifier
- **query**: The SQL query text (normalised, with literals replaced by placeholders; truncated to first 32 characters)
- **avg_avg, avg_min, avg_max, avg_cnt, avg_dev**: Simple average of log-scale errors across plan nodes (running statistics)
- **rms_avg, rms_min, rms_max, rms_cnt, rms_dev**: Root Mean Square error statistics (emphasises large estimation errors)
- **twa_avg, twa_min, twa_max, twa_cnt, twa_dev**: Time-Weighted Average error statistics (highlights errors in slow nodes)
- **wca_avg, wca_min, wca_max, wca_cnt, wca_dev**: Cost-Weighted Average error statistics (highlights errors in expensive nodes)
- **blks_avg, blks_min, blks_max, blks_cnt, blks_dev**: Block access statistics across all executions
- **local_avg, local_min, local_max, local_cnt, local_dev**: Local block statistics (work_mem indicator - sorts/joins spilling to disk)
- **time_avg, time_min, time_max, time_cnt, time_dev**: Execution time statistics per query (milliseconds)
- **jf_avg, jf_min, jf_max, jf_cnt, jf_dev**: Maximum JOIN filtered rows statistics (detects queries with inefficient join strategies)
- **lf_avg, lf_min, lf_max, lf_cnt, lf_dev**: Maximum leaf node filtered rows statistics (detects scans fetching many rows that get filtered)
- **nexecs**: Number of times the query was executed

Only queries appearing in the top 10 of **every** error metric are shown, representing the most consistently problematic queries.

## How to Use Workflow Artifacts

The workflow performs **two passes** and produces two CSV artifacts for comparison:

- **Pass 1** (`pg_track_optimizer_jobench_results_pass1`): Results **without** extra indexes
- **Pass 2** (`pg_track_optimizer_jobench_results_pass2`): Results **with** extra indexes from [Extra-Indexing](Extra-Indexing) wiki page

The results shown below are from **Pass 2** (with extra indexes). Both artifacts can be downloaded from the workflow run and imported into your own PostgreSQL database for comparative analysis.

### 1. Create the tracking table

The schema is auto-generated to match the current `pg_track_optimizer` view definition. Download the schema file: [schema](job-pass/2026-01-05-084656/schema.sql)

### 2. Import the CSV artifact

```
\copy job_tracking_data FROM 'pg_track_optimizer_results.csv' CSV HEADER;
```

### 3. Example analysis queries

Find queries with highest average error:
```sql
SELECT queryid, LEFT(query, 80) as query_preview, avg_avg, rms_avg, twa_avg, wca_avg
FROM job_tracking_data
ORDER BY avg_avg DESC
LIMIT 10;
```

Find queries appearing in top 10 of all error metrics (most consistently problematic):
```sql
WITH
  top_avg AS (SELECT queryid FROM job_tracking_data ORDER BY avg_avg DESC LIMIT 10),
  top_rms AS (SELECT queryid FROM job_tracking_data ORDER BY rms_avg DESC LIMIT 10),
  top_twa AS (SELECT queryid FROM job_tracking_data ORDER BY twa_avg DESC LIMIT 10),
  top_wca AS (SELECT queryid FROM job_tracking_data ORDER BY wca_avg DESC LIMIT 10),
  intersection AS (
    SELECT queryid FROM top_avg
    INTERSECT SELECT queryid FROM top_rms
    INTERSECT SELECT queryid FROM top_twa
    INTERSECT SELECT queryid FROM top_wca
  )
SELECT t.*
FROM job_tracking_data t
WHERE t.queryid IN (SELECT queryid FROM intersection)
ORDER BY t.avg_avg DESC;
```

---

_Automatically generated by [JO-Bench workflow](https://github.com/danolivo/pg_track_optimizer/actions/workflows/jo-bench.yml)_
