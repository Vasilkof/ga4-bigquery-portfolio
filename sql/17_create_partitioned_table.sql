CREATE OR REPLACE TABLE portfolio.events_jan_partitioned
  PARTITION BY event_dt
AS
SELECT
  event_name,
  user_pseudo_id,
  event_timestamp,
  ecommerce.purchase_revenue_in_usd,
  DATE_ADD(PARSE_DATE('%Y%m%d', event_date), INTERVAL 2099 DAY) AS event_dt
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_202101*`
