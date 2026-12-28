-- India UPI Payments Intelligence — SQL Analysis Queries
-- Tables: upi_monthly_cleaned, upi_apps_cleaned, upi_states_cleaned, upi_mcc_cleaned
-- Load the CSVs from data/ into SQLite/MySQL/BigQuery with these table names.

-- 1. Yearly UPI growth: volume, value and average ticket
SELECT year,
       ROUND(SUM(volume_in_mn) / 1000, 2)    AS volume_billion,
       ROUND(SUM(value_in_cr) / 100000, 2)   AS value_lakh_crore,
       ROUND(AVG(avg_ticket_rs), 0)          AS avg_ticket_rs
FROM upi_monthly_cleaned
GROUP BY year
ORDER BY year;

-- 2. Top 5 record months by transaction volume
SELECT period,
       ROUND(volume_in_mn / 1000, 2)  AS volume_billion,
       ROUND(value_in_cr / 100000, 2) AS value_lakh_crore,
       ROUND(avg_ticket_rs, 0)        AS avg_ticket_rs
FROM upi_monthly_cleaned
ORDER BY volume_in_mn DESC
LIMIT 5;

-- 3. Latest month KPIs with YoY growth
SELECT period, volume_bn, value_lakh_cr,
       ROUND(avg_ticket_rs, 0) AS avg_ticket_rs,
       ROUND(yoy_growth_pct, 1) AS yoy_growth_pct,
       no_of_banks_live_on_upi
FROM upi_monthly_cleaned
ORDER BY period DESC
LIMIT 1;

-- 4. App market share in the latest month (share of reported app volume)
SELECT application_name,
       ROUND(total_volume_mn, 1) AS volume_million,
       ROUND(total_volume_mn * 100.0 / SUM(total_volume_mn) OVER (), 1) AS share_pct,
       ROUND(total_value_cr * 10 / total_volume_mn, 0) AS avg_ticket_rs
FROM upi_apps_cleaned
WHERE period = (SELECT MAX(period) FROM upi_apps_cleaned)
ORDER BY total_volume_mn DESC
LIMIT 15;

-- 5. Fastest growing apps: latest month vs 12 months ago (10M+ base)
WITH latest AS (SELECT MAX(period) AS p FROM upi_apps_cleaned)
SELECT a.application_name,
       ROUND(b.total_volume_mn, 1) AS volume_12m_ago_mn,
       ROUND(a.total_volume_mn, 1) AS volume_now_mn,
       ROUND((a.total_volume_mn / b.total_volume_mn - 1) * 100, 1) AS growth_pct
FROM upi_apps_cleaned a
JOIN upi_apps_cleaned b
  ON a.application_name = b.application_name
 AND b.period = strftime('%Y-%m', date((SELECT p FROM latest) || '-01', '-12 months'))
WHERE a.period = (SELECT p FROM latest)
  AND b.total_volume_mn >= 10
ORDER BY growth_pct DESC
LIMIT 15;

-- 6. Premium vs mass-market apps by average ticket (latest month, 50M+ volume)
SELECT application_name,
       ROUND(total_volume_mn, 1) AS volume_million,
       ROUND(total_value_cr * 10 / total_volume_mn, 0) AS avg_ticket_rs
FROM upi_apps_cleaned
WHERE period = (SELECT MAX(period) FROM upi_apps_cleaned)
  AND total_volume_mn >= 50
ORDER BY avg_ticket_rs DESC
LIMIT 15;

-- 7. Top states in the latest state month (Unclassified shown separately)
SELECT state_union_territory,
       ROUND(volume_in_mn, 1) AS volume_million,
       ROUND(volume_contribution, 1) AS contribution_pct,
       ROUND(value_in_cr * 10 / volume_in_mn, 0) AS avg_ticket_rs
FROM upi_states_cleaned
WHERE period = (SELECT MAX(period) FROM upi_states_cleaned)
ORDER BY volume_in_mn DESC
LIMIT 15;

-- 8. Telangana trend (handles TELANGANA / TELANGANA Total name variants)
SELECT period,
       ROUND(SUM(volume_in_mn), 1) AS volume_million,
       ROUND(SUM(volume_contribution), 2) AS contribution_pct
FROM upi_states_cleaned
WHERE state_union_territory LIKE 'TELANGANA%'
GROUP BY period
ORDER BY period;

-- 9. Top merchant categories by volume (latest MCC month, excl. Total/Others)
SELECT description,
       ROUND(volume_in_mn, 1) AS volume_million,
       ROUND(value_in_cr, 0) AS value_crore,
       ROUND(value_in_cr * 10 / volume_in_mn, 0) AS avg_ticket_rs
FROM upi_mcc_cleaned
WHERE period = (SELECT MAX(period) FROM upi_mcc_cleaned)
  AND description NOT IN ('Total', 'Others')
ORDER BY volume_in_mn DESC
LIMIT 15;

-- 10. Highest average-ticket merchant categories (100M+ transactions)
SELECT description,
       ROUND(volume_in_mn, 1) AS volume_million,
       ROUND(value_in_cr * 10 / volume_in_mn, 0) AS avg_ticket_rs
FROM upi_mcc_cleaned
WHERE period = (SELECT MAX(period) FROM upi_mcc_cleaned)
  AND description NOT IN ('Total', 'Others')
  AND volume_in_mn >= 100
ORDER BY avg_ticket_rs DESC
LIMIT 15;
