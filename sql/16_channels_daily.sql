WITH
  channel_stats AS (
    SELECT
      event_date,
      traffic_source.medium,
      COUNT(DISTINCT user_pseudo_id) AS users,
      COUNTIF(event_name = 'purchase') AS purchases,
      SUM(ecommerce.purchase_revenue_in_usd) AS revenue
    FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
    GROUP BY traffic_source.medium, event_date
  )
SELECT
  medium,
  event_date,
  users,
  purchases,
  revenue
FROM channel_stats
ORDER BY medium, event_date DESC
