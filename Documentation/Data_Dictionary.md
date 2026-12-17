# Data Dictionary — Maven Toys Retail Sales & Inventory Analysis

| Item | Detail |
|---|---|
| Source | Mexico Toy Sales dataset, Maven Analytics (original files kept unchanged in `Dataset_Raw/`) |
| Analysis-ready files | `Dataset_Working/*_clean.csv` |
| Period covered | 2022-01-01 to 2023-09-30 (638 days) |
| Currency | USD (`Product_Cost`, `Product_Price`) |
| Table naming | lowercase: `sales`, `products`, `stores`, `inventory`, `calendar` (same names in Excel, SQL, Python and Power BI) |

## 1. Tables at a glance

| Table | File | Rows | Columns | One row represents | Primary key |
|---|---|---|---|---|---|
| `sales` | `sales_clean.csv` | 829,262 | 5 | One sales transaction line | `Sale_ID` |
| `products` | `products_clean.csv` | 35 | 5 | One product | `Product_ID` |
| `stores` | `stores_clean.csv` | 50 | 5 | One store | `Store_ID` |
| `inventory` | `inventory_clean.csv` | 1,593 | 3 | Stock snapshot of one product in one store | (`Store_ID`, `Product_ID`) composite |
| `calendar` | `calendar_clean.csv` | 638 | 1 | One calendar day | `Date` |

## 2. Column definitions

The PostgreSQL types are proposals for the SQL stage.

### 2.1 `sales`

| Column | Data type | PostgreSQL type | Description | Role |
|---|---|---|---|---|
| `Sale_ID` | Whole number | `INTEGER` | Unique transaction ID (1 to 829,262, no gaps) | Primary key |
| `Date` | Date (`yyyy-mm-dd`) | `DATE` | Date of the transaction | Foreign key → `calendar.Date` |
| `Store_ID` | Whole number | `INTEGER` | Store where the sale happened | Foreign key → `stores.Store_ID` |
| `Product_ID` | Whole number | `INTEGER` | Product sold | Foreign key → `products.Product_ID` |
| `Units` | Whole number | `INTEGER` | Units sold (range 1 to 30) | Measure |

### 2.2 `products`

| Column | Data type | PostgreSQL type | Description | Role |
|---|---|---|---|---|
| `Product_ID` | Whole number | `INTEGER` | Unique product ID (1 to 35) | Primary key |
| `Product_Name` | Text | `TEXT` | Product name (unique) | Attribute |
| `Product_Category` | Text | `TEXT` | Category: Toys, Art & Crafts, Games, Sports & Outdoors, Electronics | Attribute |
| `Product_Cost` | Fixed decimal | `NUMERIC(8,2)` | Cost per unit in USD (1.99 to 34.99) | Measure (unit cost) |
| `Product_Price` | Fixed decimal | `NUMERIC(8,2)` | Retail price per unit in USD (2.99 to 39.99) | Measure (unit price) |

### 2.3 `stores`

| Column | Data type | PostgreSQL type | Description | Role |
|---|---|---|---|---|
| `Store_ID` | Whole number | `INTEGER` | Unique store ID (1 to 50) | Primary key |
| `Store_Name` | Text | `TEXT` | Store name (unique) | Attribute |
| `Store_City` | Text | `TEXT` | City in Mexico (29 cities) | Attribute |
| `Store_Location` | Text | `TEXT` | Location type in the city: Downtown (29 stores), Commercial (12), Residential (6), Airport (3) | Attribute |
| `Store_Open_Date` | Date (`yyyy-mm-dd`) | `DATE` | Opening date (1992-09-18 to 2016-05-18) | Attribute |

### 2.4 `inventory`

| Column | Data type | PostgreSQL type | Description | Role |
|---|---|---|---|---|
| `Store_ID` | Whole number | `INTEGER` | Store holding the stock | Foreign key → `stores.Store_ID` (part of composite key) |
| `Product_ID` | Whole number | `INTEGER` | Product in stock | Foreign key → `products.Product_ID` (part of composite key) |
| `Stock_On_Hand` | Whole number | `INTEGER` | Units in stock at the snapshot (0 to 139) | Measure |

### 2.5 `calendar`

| Column | Data type | PostgreSQL type | Description | Role |
|---|---|---|---|---|
| `Date` | Date (`yyyy-mm-dd`) | `DATE` | Calendar day (2022-01-01 to 2023-09-30) | Primary key |

## 3. Relationships

| From (many) | To (one) | Join column | Cardinality |
|---|---|---|---|
| `sales` | `stores` | `Store_ID` | many-to-one |
| `sales` | `products` | `Product_ID` | many-to-one |
| `sales` | `calendar` | `Date` | many-to-one |
| `inventory` | `stores` | `Store_ID` | many-to-one |
| `inventory` | `products` | `Product_ID` | many-to-one |

```mermaid
erDiagram
    STORES ||--o{ SALES : "Store_ID"
    PRODUCTS ||--o{ SALES : "Product_ID"
    CALENDAR ||--o{ SALES : "Date"
    STORES ||--o{ INVENTORY : "Store_ID"
    PRODUCTS ||--o{ INVENTORY : "Product_ID"
```

`sales` and `inventory` are fact-style tables. `products`, `stores` and `calendar` are lookup tables whose keys are unique, so joining a fact table to them never duplicates rows.

## 4. Data quality checks

| Check | Result |
|---|---|
| Missing values and error values | 0% in every column of all five tables |
| `sales.Sale_ID` | Unique and continuous from 1 to 829,262 |
| `products.Product_ID`, `stores.Store_ID` | Unique (35 and 50) |
| `inventory` (`Store_ID`, `Product_ID`) | No duplicate combinations |
| Referential integrity (Left Anti Join) | 0 unmatched rows for sales → products, sales → stores, sales → calendar, inventory → stores, inventory → products |
| Value ranges | `Units` 1 to 30, `Product_Cost` 1.99 to 34.99, `Product_Price` 2.99 to 39.99, `Stock_On_Hand` 0 to 139; no negative values, no zero units |
| Price versus cost | Price is above cost for every product (smallest gross profit on a sales line is $1.00) |
| Dates | No sale is dated before its store opened; all stores opened before the sales period; calendar range equals the sales date range |

## 5. Cleaning decisions

| File | Change | Reason |
|---|---|---|
| `products_clean.csv` | Removed `$` and trailing spaces from cost and price (`$9.99 ` → `9.99`) | Raw text cannot be imported into numeric columns in PostgreSQL or Python |
| `stores_clean.csv` | Corrected city typo `Cuidad de Mexico` → `Ciudad de Mexico` (4 stores); opening date written as `yyyy-mm-dd` | Consistent spelling; unambiguous date format |
| `calendar_clean.csv` | Date format `m/d/yyyy` → `yyyy-mm-dd` | Same date format as `sales` and `stores` |
| `sales_clean.csv`, `inventory_clean.csv` | No change (file hash identical to the raw files) | Already valid |

No rows were removed. The 77 inventory rows with `Stock_On_Hand = 0` are valid data and were kept.

## 6. Derived columns and metrics

Derived columns in the analysis table `sales_enriched` (Power Query: `sales` joined with `products` and `stores`, 829,262 rows, 18 columns):

| Column | Definition |
|---|---|
| `Revenue` | `Units × Product_Price` |
| `COGS` | `Units × Product_Cost` |
| `Gross_Profit` | `Revenue − COGS` |
| `Year`, `Month_Number` | Year and month number of `Date` |
| `Year_Month` | `Date` as text `yyyy-MM` (sorts chronologically) |

Metric definitions (the same in Excel, SQL, Python and Power BI):

| Metric | Definition |
|---|---|
| Total Units | `SUM(Units)` |
| Total Revenue | `SUM(Revenue)` |
| Total COGS | `SUM(COGS)` |
| Total Gross Profit | `Total Revenue − Total COGS` |
| Profit Margin | `Total Gross Profit ÷ Total Revenue` (calculated from totals, never an average of row margins) |
| Inventory Value at Cost | `Stock_On_Hand × Product_Cost` |
| Inventory Value at Retail | `Stock_On_Hand × Product_Price` |

Benchmark values for cross-tool validation (full period):

| Metric | Value |
|---|---|
| Total Units | 1,090,565 |
| Total Revenue | $14,444,572.35 |
| Total COGS | $10,430,543.35 |
| Total Gross Profit | $4,014,029.00 |
| Profit Margin | 27.79% |

## 7. Assumptions and limitations

1. **Gross Profit is not Net Profit.** Operating expenses are not in the data.
2. **Price and cost are single static values per product.** Discounts and price changes cannot be observed, so changes in average price per unit come from product mix only.
3. **Inventory is a snapshot.** There is no stock movement history, so stock turnover and stock build-up cannot be measured. Only 1,593 of the 1,750 possible store–product combinations have an inventory row; the reason is unknown.
4. `Stock_On_Hand = 0` means zero stock at the snapshot date, not how long the product has been out of stock.
5. 2023 covers January to September only. Year-over-year comparisons use the same months (January to September).
