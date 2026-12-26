-- Same query on three tables: number of purchases on 20 January 2021
-- (dates in the test tables are shifted by 2099 days: 2021-01-20 -> 2026-10-20)

-- 1. Original daily tables: 27 MB read
SELECT COUNT(*)
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_202101*`
WHERE event_name = 'purchase' AND event_date = '20210120';

-- 2. Partitioned by day: 1.27 MB read
SELECT COUNT(*)
FROM `portfolio.events_jan_partitioned`
WHERE event_name = 'purchase' AND event_dt = DATE '2026-10-20';

-- 3. Partitioned + clustered by event_name: 1.27 MB read
SELECT COUNT(*)
FROM `portfolio.events_jan_clustered`
WHERE event_name = 'purchase' AND event_dt = DATE '2026-10-20';
