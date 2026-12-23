CREATE OR REPLACE VIEW `sql-exercise-2026.malaysia_cars_2026.clean_cars_2026` AS
SELECT
  date_reg,
  DATE_TRUNC(date_reg, MONTH) AS reg_month,
  EXTRACT(MONTH FROM date_reg) AS month_num,
  maker,
  model,
  -- 1. Categorize Local vs Foreign Brands
  CASE
    WHEN maker IN ('Perodua', 'Proton') THEN 'Local Brand'
    ELSE 'Foreign Brand'
  END AS brand_origin,
  -- 2. Group Fuel Types (EV vs Hybrid vs ICE)
  CASE
    WHEN fuel = 'electric' THEN 'EV (Electric)'
    WHEN fuel LIKE '%hybrid%' THEN 'Hybrid'
    ELSE 'ICE (Petrol/Diesel)'
  END AS fuel_category,
  -- 3. Standardize Vehicle Type Names
  CASE
    WHEN type = 'motokar' THEN 'Sedan / Hatchback'
    WHEN type = 'jip' THEN 'SUV / 4x4'
    WHEN type = 'motokar_pelbagai_utiliti' THEN 'MPV'
    WHEN type = 'pick_up' THEN 'Pick-up Truck'
    WHEN type = 'window_van' THEN 'Van'
    ELSE 'Other'
  END AS vehicle_type,
  -- 4. Distinguish Registration Channel (E-Daftar vs State Counter)
  CASE
    WHEN state = 'Rakan Niaga' THEN 'Dealer / E-Daftar'
    ELSE 'JPJ State Counter'
  END AS reg_channel,
  state,
  colour
FROM `sql-exercise-2026.malaysia_cars_2026.raw_cars_2026`
WHERE date_reg IS NOT NULL;
