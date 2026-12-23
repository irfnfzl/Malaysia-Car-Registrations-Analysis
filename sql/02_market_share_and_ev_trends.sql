-- Analysis 1: Market Share of Top 10 Car Brands in Malaysia (2026)
WITH maker_totals AS (
  SELECT
    maker,
    brand_origin,
    COUNT(*) AS total_units
  FROM `sql-exercise-2026.malaysia_cars_2026.clean_cars_2026`
  GROUP BY maker, brand_origin
)

SELECT
  maker,
  brand_origin,
  total_units,
  ROUND(total_units / SUM(total_units) OVER () * 100, 2) AS market_share_pct
FROM maker_totals
ORDER BY total_units DESC
LIMIT 10;


-- Analysis 2: Monthly Trend & EV Adoption Rate (Jan - Oct 2026)
SELECT
  reg_month,
  COUNT(*) AS total_cars,
  COUNTIF(fuel_category = 'EV (Electric)') AS ev_units,
  COUNTIF(fuel_category = 'Hybrid') AS hybrid_units,
  ROUND(COUNTIF(fuel_category = 'EV (Electric)') / COUNT(*) * 100, 2) AS ev_share_pct
FROM `sql-exercise-2026.malaysia_cars_2026.clean_cars_2026`
GROUP BY reg_month
ORDER BY reg_month;
