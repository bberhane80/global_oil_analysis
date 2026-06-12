# Global Oil Price Analysis
### SQL exploration of 40 years of U.S. energy market data

---

## Problem Statement

Crude oil is the foundation of the global energy economy. Its price influences 
everything from the cost of filling a gas tank to the inflation rate of entire 
nations. Understanding how crude oil prices have moved over four decades, where 
the major shocks occurred, and how upstream price movements flow through to 
retail consumers is essential context for energy economists, commodity analysts, 
and policy researchers.

This project uses SQL to explore those relationships across 40 years of U.S. 
government data from the Energy Information Administration (EIA). It was built 
as part of an independent economics study focused on energy markets, commodity 
price dynamics, and global trade.

---

## Data Sources

All data sourced from the U.S. Energy Information Administration (eia.gov) — 
the official U.S. government source for energy statistics.

| Table | Source File | Contents | Granularity | Period |
|---|---|---|---|---|
| `crude_oil_prices` | PET_PRI_SPT_S1_D.xls | WTI and Brent crude spot prices | Daily | 1986–2026 |
| `gasoline_retail_prices` | psw14.xls | Retail pump prices by US region | Weekly | 1990–2026 |
| `fuel_spot_prices` | PET_PRI_SPT_S1_D.xls | Wholesale gasoline, heating oil, jet fuel | Daily | 1986–2026 |

**Database:** PostgreSQL (local)
**Query tool:** DBeaver

---

## Analytical Questions

This project answers four progressively complex business questions:

1. **How have WTI and Brent crude oil prices trended annually since 1986, 
   and what is the historical Brent-WTI spread?**

2. **Which years experienced the most extreme price shocks, and can we 
   classify each year as a boom, crash, or stable market?**

3. **When crude oil prices move, how quickly and how strongly do retail 
   gasoline prices follow — and how does the pass-through ratio change 
   over time?**

4. **Which US regions consistently pay the most and least for retail 
   gasoline, and has the regional price gap widened or narrowed over 
   four decades?**

---

## SQL Concepts Demonstrated

- `GROUP BY` with aggregate functions (`AVG`, `MIN`, `MAX`, `COUNT`)
- Common Table Expressions (`WITH` / CTEs) chained across multiple layers
- Window functions (`LAG`, `RANK`) for period-over-period analysis
- Date functions (`EXTRACT`, `DATE_TRUNC`) for time-based aggregation
- Multi-table `INNER JOIN` across different data granularities
- `CASE WHEN` for market condition classification and labelling
- `GREATEST` / `LEAST` for cross-column comparisons
- `NULL` handling with `IS NOT NULL` filters
- Percentage change calculations using arithmetic operators

---

## Project Structure

oil-price-analysis/
│

├── README.md

├── layer1_annual_price_trends.sql

├── layer2_market_conditions.sql

├── layer3_crude_to_retail_passthrough.sql

└── layer4_regional_price_analysis.sql

---

## Key Findings

**1. Four major price shock events are clearly visible in the data:**
- **1998** — Asian financial crisis drove WTI to a multi-decade low
- **2008** — WTI peaked above $130 before collapsing over 50% within 
  the same year
- **2020** — COVID-19 demand collapse caused the single largest 
  year-over-year percentage drop in the dataset
- **2022** — Russia-Ukraine conflict drove prices back to near 2008 highs

**2. The Brent-WTI spread inverted between 2010 and 2013:**
Historically Brent trades at a premium to WTI. The US shale oil boom 
created a domestic supply glut that pushed WTI below Brent by an 
unusually wide margin during this period — a structural anomaly visible 
directly in the annual spread data.

**3. Retail gasoline prices consistently lag crude oil movements:**
The weekly pass-through analysis shows retail prices respond to crude 
increases faster than they respond to crude decreases — a pattern 
known in energy economics as rockets and feathers pricing.

**4. West Coast drivers consistently pay a significant premium:**
The Gulf Coast region pays below the national average in almost every 
year on record due to proximity to US refining capacity. The West Coast 
pays above the national average in every year on record due to 
California's stricter fuel blend requirements and higher state taxes. 
The regional gap widens significantly during supply shock years.

---

## How to Reproduce This Project

**Requirements:** PostgreSQL 14+, DBeaver (or any SQL client)

1. Download the three source files from eia.gov:
   - Crude oil spot prices: search `PET_PRI_SPT_S1_D`
   - Retail gasoline prices: search `psw14`

2. Create a database called `energy_analysis` in PostgreSQL

3. Create the three tables using the schema defined in each layer file

4. Import the cleaned CSVs into the corresponding tables via DBeaver's 
   import wizard

5. Run the four layer files in order — each builds on the previous

---

## About This Project

Built as part of a SQL portfolio development process targeting 
business analyst roles in large corporate environments. Domain focus: 
energy economics, commodity markets, and global trade.

**Tools:** PostgreSQL · DBeaver · GitHub Desktop  
**Data source:** U.S. Energy Information Administration (eia.gov)
