# Maven Toys: Retail Sales & Inventory Performance Analysis

An end-to-end analysis of a Mexican toy retailer's sales, profitability, store performance and inventory, built with **Excel, SQL (PostgreSQL), Python and Power BI**. Every key figure was calculated independently in all four tools and matched exactly.

## Business questions

1. How did sales perform overall, and how did they change month by month?
2. Which products and categories earn the most (and least) gross profit?
3. How do stores, cities and store locations compare?
4. What is the state of inventory and the estimated value of stock?
5. What should the business do based on the data?

## Dataset

**Mexico Toy Sales** from Maven Analytics: 829,262 sales transactions (January 2022 to September 2023) across 50 stores and 35 products, plus an inventory snapshot. Prices and costs are in USD.

| Table | Rows | Description |
|---|---|---|
| `sales` | 829,262 | One transaction line: date, store, product, units |
| `products` | 35 | Name, category, unit cost, unit price |
| `stores` | 50 | Name, city, location type, opening date |
| `inventory` | 1,593 | Stock on hand per store and product (single snapshot) |
| `calendar` | 638 | One row per day |

The full column definitions, keys and relationships are in [`Documentation/Data_Dictionary.md`](Documentation/Data_Dictionary.md).

## Headline results

| Metric | Value |
|---|---|
| Total Revenue | $14,444,572.35 |
| Total COGS | $10,430,543.35 |
| Total Gross Profit | $4,014,029.00 |
| Profit Margin | 27.79% |
| Units sold | 1,090,565 |
| Stock value (at cost / at retail) | $300,209.58 / $410,240.58 |

Gross Profit is revenue minus cost of goods sold. It is not net profit.

## Key findings

The full write-up, with evidence for each point, is in [`Documentation/Business_Insights_and_Recommendations.md`](Documentation/Business_Insights_and_Recommendations.md).

1. **Volume grew faster than profit.** January–September 2023 vs 2022: units +40.75%, revenue +30.86%, gross profit +16.04%, margin 29.55% → 26.20%. Gross profit per unit fell 17.6% ($4.09 → $3.37). Prices and costs are fixed per product in the data, so this is driven by product mix.
2. **Growth came from three Art & Crafts products** (Barrel O' Slime, Magic Sand, Etch A Sketch), which added $316,310 of gross profit, more than the whole net increase of $252,205.
3. **Profit is concentrated.** The top 5 of 35 products generate 47.86% of gross profit. Colorbuds alone generates 20.8%, yet its units fell 53% (January–September) even though it is fully stocked.
4. **Revenue and profit rank categories differently.** Toys has the highest revenue but the lowest margin (21.20%); Electronics has 12.3% of units but about 25% of gross profit (44.57% margin).
5. **Revenue peaked in March 2023** ($883,516) and was 25% lower by September, with the August drop spread across all five categories.
6. **Airport stores earn the most per store** ($126,016 vs a $80,281 company average), but compared with other stores in the same city the advantage is +72%, +47% and 0% in the three cities that have one, so it is not universal.
7. **Inventory is thin and uneven.** Stock covers about 15 days at the 2023 sales pace; Barrel O' Slime, Dino Egg and Action Figure are under 9 days. 4.83% of inventory rows are zero-stock, and 57% of those belong to five products.

## Dashboard (Power BI)

Three pages: executive overview, product and store performance, and inventory analysis. Slicers for year, category and location are synchronised across pages, and inventory pages are intentionally not filtered by date.

![Executive Overview](Documentation/images/dashboard_1_executive_overview.png)

![Product and Store Performance](Documentation/images/dashboard_2_product_store_performance.png)

![Inventory Analysis](Documentation/images/dashboard_3_inventory_analysis.png)

## Selected Python visuals

![Monthly revenue and gross profit](Documentation/images/01_monthly_trend.png)

![Year-over-year change](Documentation/images/06_yoy_growth.png)

## Tools and techniques

| Tool | What was done |
|---|---|
| **Excel** | Power Query (inspection, cleaning, merges, custom columns), Data Model, PivotTables and PivotCharts, DAX measures |
| **SQL (PostgreSQL)** | Schema with primary and foreign keys, `INNER`, `LEFT`, `CROSS` and self joins, `GROUP BY`, `CASE WHEN`, CTEs, subqueries, date functions |
| **Python** | pandas (`merge` with `validate`, `groupby`), validation against the other tools, matplotlib and seaborn visuals |
| **Power BI** | Data model with five relationships, DAX (`SUMX`, `RELATED`, `CALCULATE`, `DIVIDE`, `SAMEPERIODLASTYEAR`, `HASONEVALUE`, `ALL`), Top N filters, synchronised slicers |

## Data quality and validation

- No missing values, errors or duplicate keys in any table; zero unmatched keys in every relationship (Left Anti Join checks). No row was removed.
- Cleaning was limited to three files: removed `$` and spaces from product prices, corrected the city typo "Cuidad de Mexico" to "Ciudad de Mexico", and unified date formats to `yyyy-mm-dd`. The raw files are untouched in `Dataset_Raw/`, and unchanged files were verified identical by file hash.
- Joins were checked to keep the transaction count at 829,262.
- Cross-tool results:

| Metric | Excel | SQL | Python | Power BI |
|---|---|---|---|---|
| Total Revenue | $14,444,572.35 | $14,444,572.35 | $14,444,572.35 | $14,444,572.35 |
| Total Gross Profit | $4,014,029.00 | $4,014,029.00 | $4,014,029.00 | $4,014,029.00 |
| Profit Margin | 27.79% | 27.79% | 27.79% | 27.79% |
| Stock units | 29,742 | 29,742 | 29,742 | 29,742 |

## Project structure

```
Maven-Toys-Retail-Analysis/
├── Dataset_Raw/          # original files, never modified
├── Dataset_Working/      # cleaned files (*_clean.csv) used by every tool
├── Excel/
│   ├── 00_Data_Inspection.xlsx   # profiling and quality checks on the raw data
│   └── 01_Excel_Analysis.xlsx    # enriched model, DAX measures, PivotTables
├── SQL/
│   ├── 01_create_tables.sql
│   ├── 02_import_data.sql        # equivalent psql commands (load was done with pgAdmin)
│   └── 03_business_queries.sql
├── Python/
│   └── 01_inspection_and_metrics.ipynb
├── PowerBI/
│   └── Maven_Toys_Dashboard.pbix
├── Documentation/
│   ├── Data_Dictionary.md
│   ├── Business_Insights_and_Recommendations.md
│   └── images/
├── requirements.txt
└── README.md
```

## How to reproduce

1. **SQL:** create a PostgreSQL database named `maven_toys`, run `SQL/01_create_tables.sql`, import the five `Dataset_Working/*_clean.csv` files in this order (calendar, stores, products, sales, inventory; header row, comma delimiter, UTF-8), then run `SQL/03_business_queries.sql`.
2. **Python:** `python -m venv .venv`, activate it, `pip install -r requirements.txt`, then open the notebook in `Python/` (it reads the CSV files through relative paths).
3. **Excel and Power BI:** the queries point to the original folder on the author's machine. After opening the files, update the source path under *Data source settings* to your local `Dataset_Working` folder.

## Limitations

- Gross profit excludes operating expenses, so it is not net profit.
- Each product has a single price and cost, so discounts and price changes cannot be observed.
- Inventory is one snapshot, so stock turnover and stock build-up cannot be measured. 41 of the 157 missing store–product stock rows had sales, so stock totals are a lower bound.
- 2023 covers January to September only; year-over-year comparisons use the same nine months.
- Airport results rest on three stores.

## Data source

Mexico Toy Sales dataset, published by [Maven Analytics](https://mavenanalytics.io/data-playground) for learning purposes. This repository is an independent analysis and is not affiliated with Maven Analytics.

## About

Built by **Stevanus**, Informatics student, as a portfolio project for entry-level Data Analyst, Business Analyst and BI Analyst roles.

- GitHub: https://github.com/hepidaeli
- LinkedIn: www.linkedin.com/in/hepi-rahmat-stevanus-daeli-1b007931b
- Email: hepidaeli1326@gmail.com
