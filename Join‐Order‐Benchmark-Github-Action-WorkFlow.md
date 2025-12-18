It is designed to check behaviour of these error criteria on complex queries.

Links:
* The workflow's [script](https://github.com/danolivo/pg_track_optimizer/actions/workflows/jo-bench.yml).

After the test passes a dump of the extension's output is saved as an artifact, available for a week.

# How to use
At first, create a schema to copy the data. For example, you may use the following SQL statement:

```
CREATE TABLE job_tracking_data (
  queryid         bigint,
  query           text,
  avg_error       double precision,
  rms_error       double precision,
  twa_error       double precision,
  wca_error       double precision,
  evaluated_nodes integer,
  plan_nodes      integer,
  exec_time       double precision,
  nexecs          bigint 
);
```

And afterwards copy the data:
```
\copy job_tracking_data FROM 'pg_track_optimizer_results.csv' CSV HEADER;
```