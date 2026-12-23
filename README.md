# Malaysia Car Registrations Analysis (Jan – Oct 2026)

An end-to-end data analytics portfolio project analyzing **715,879 vehicle registration records** in Malaysia from `data.gov.my` (JPJ). Built using **Google BigQuery (SQL)** for data transformation and **Looker Studio** for executive dashboarding.

![Dashboard Preview](dashboard_preview.png)

## 1. Business Objectives
* Measure market share across **99 active brands** and **535 models** (Local vs. Foreign).
* Track monthly registration volume and **Electric Vehicle (EV) / Hybrid** adoption trends.
* Segment demand across vehicle body types and registration channels.

## 2. Tech Stack & Workflow
* **Data Source:** Malaysia Open Data Portal (`data.gov.my` — JPJ 2026 Car Registrations CSV).
* **Cloud & Transformation:** Google BigQuery Sandbox — built a reusable SQL View (`clean_cars_2026`) using `CASE WHEN`, `DATE_TRUNC`, CTEs (`WITH`), Window Functions, and `COUNTIF`.
* **Visualization:** Looker Studio interactive 1-page executive dashboard.

## 3. Key Business Insights
* **Strong Local Dominance:** **Perodua** (~38.5%) and **Proton** (~24.0%) command over **62%** of total registrations. **Chery** (3.5%) broke into the Top 5 foreign brands behind Toyota and Honda.
* **EV & Hybrid Footprint:** **EVs account for 8.1%** and **Hybrids 6.3%** of total registrations (ICE remains at 85.6%). EV share peaked in **August 2026 at 11.43% (8,833 units)**.
* **Body Type Preference:** Sedans/Hatchbacks lead demand (**407,608 units**), followed by SUVs/4x4s (**204,572 units**).
* **Data Quality Note:** Over **87%** of records list `Rakan Niaga` under the state column, reflecting registrations processed via dealership e-daftar systems rather than state JPJ counters.

## 4. Files Included
* `sql/01_clean_cars_view.sql` — Data cleaning & feature engineering view.
* `sql/02_market_share_and_ev_trends.sql` — Analytical queries using CTEs & Window Functions.
* `dashboard_preview.png` — Screenshot of the Looker Studio executive report.
* **Live Dashboard:** `[[https://datastudio.google.com/reporting/c453adb9-1b2a-4e24-a467-4e3c81aea847]]`
