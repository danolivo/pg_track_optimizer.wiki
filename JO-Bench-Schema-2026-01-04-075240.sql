-- Auto-generated schema for importing pg_track_optimizer JO-Bench results
-- Generated on: 2026-01-04 07:52:40 UTC
-- Extension commit: 377f387

 CREATE TABLE job_tracking_data (+
   queryid bigint,               +
   query text,                   +
   avg_min double precision,     +
   avg_max double precision,     +
   avg_cnt double precision,     +
   avg_avg double precision,     +
   avg_dev double precision,     +
   rms_min double precision,     +
   rms_max double precision,     +
   rms_cnt double precision,     +
   rms_avg double precision,     +
   rms_dev double precision,     +
   twa_min double precision,     +
   twa_max double precision,     +
   twa_cnt double precision,     +
   twa_avg double precision,     +
   twa_dev double precision,     +
   wca_min double precision,     +
   wca_max double precision,     +
   wca_cnt double precision,     +
   wca_avg double precision,     +
   wca_dev double precision,     +
   blks_min double precision,    +
   blks_max double precision,    +
   blks_cnt double precision,    +
   blks_avg double precision,    +
   blks_dev double precision,    +
   local_min double precision,   +
   local_max double precision,   +
   local_cnt double precision,   +
   local_avg double precision,   +
   local_dev double precision,   +
   time_min double precision,    +
   time_max double precision,    +
   time_cnt double precision,    +
   time_avg double precision,    +
   time_dev double precision,    +
   jf_min double precision,      +
   jf_max double precision,      +
   jf_cnt double precision,      +
   jf_avg double precision,      +
   jf_dev double precision,      +
   lf_min double precision,      +
   lf_max double precision,      +
   lf_cnt double precision,      +
   lf_avg double precision,      +
   lf_dev double precision,      +
   evaluated_nodes integer,      +
   plan_nodes integer,           +
   nexecs bigint                 +
 );

-- Import command:
-- \copy job_tracking_data FROM 'pg_track_optimizer_results.csv' CSV HEADER;
