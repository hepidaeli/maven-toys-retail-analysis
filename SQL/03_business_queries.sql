-- Tahap 3, langkah 4: business queries, kelompok A
-- Tujuan: menjawab analisis nomor 2 (tren bulanan) dan nomor 4 (kategori) memakai SQL. 


-- Query A1: tren penjualan bulanan
SELECT
    TO_CHAR(s.date, 'YYYY-MM')                          AS year_month,
    SUM(s.units)                                        AS total_units,
    SUM(s.units * p.product_price)                      AS total_revenue,
    SUM(s.units * (p.product_price - p.product_cost))   AS total_gross_profit
FROM sales AS s
INNER JOIN products AS p ON s.product_id = p.product_id
GROUP BY TO_CHAR(s.date, 'YYYY-MM')
ORDER BY year_month;


--Query A2: performa kategori
SELECT
    p.product_category,
    SUM(s.units)                                        AS total_units,
    SUM(s.units * p.product_price)                      AS total_revenue,
    SUM(s.units * (p.product_price - p.product_cost))   AS total_gross_profit,
    ROUND(100.0 * SUM(s.units * (p.product_price - p.product_cost))
          / SUM(s.units * p.product_price), 2)          AS profit_margin_pct
FROM sales AS s
INNER JOIN products AS p ON s.product_id = p.product_id
GROUP BY p.product_category
ORDER BY total_revenue DESC;


--Query A3: filter dengan WHERE (Januari–September 2023)
SELECT
    SUM(s.units)                                        AS units_jan_sep_2023,
    SUM(s.units * (p.product_price - p.product_cost))   AS gross_profit_jan_sep_2023
FROM sales AS s
INNER JOIN products AS p ON s.product_id = p.product_id
WHERE s.date BETWEEN DATE '2023-01-01' AND DATE '2023-09-30';


--======================================================================

-- Tahap 3, langkah 5: business queries, kelompok B
-- Tujuan: menjawab analisis produk (nomor 3), toko (nomor 5), serta kota dan lokasi (nomor 6). 
-- menggunakan CTE, subquery, dan join ke beberapa tabel.

--Query B1: lima produk dengan Gross Profit tertinggi
WITH product_perf AS (
    SELECT
        p.product_name,
        p.product_category,
        SUM(s.units)                                       AS total_units,
        SUM(s.units * p.product_price)                     AS total_revenue,
        SUM(s.units * (p.product_price - p.product_cost))  AS total_gross_profit
    FROM sales AS s
    INNER JOIN products AS p ON s.product_id = p.product_id
    GROUP BY p.product_name, p.product_category
)
SELECT
    product_name,
    product_category,
    total_units,
    total_revenue,
    total_gross_profit,
    ROUND(100.0 * total_gross_profit / total_revenue, 2)  AS profit_margin_pct,
    ROUND(100.0 * total_gross_profit
          / (SELECT SUM(total_gross_profit) FROM product_perf), 2) AS gp_share_pct
FROM product_perf
ORDER BY total_gross_profit DESC
LIMIT 5;


--Query B1b: lima produk terbawah
WITH product_perf AS (
    SELECT
        p.product_name,
        p.product_category,
        SUM(s.units)                                       AS total_units,
        SUM(s.units * p.product_price)                     AS total_revenue,
        SUM(s.units * (p.product_price - p.product_cost))  AS total_gross_profit
    FROM sales AS s
    INNER JOIN products AS p ON s.product_id = p.product_id
    GROUP BY p.product_name, p.product_category
)
SELECT
    product_name,
    product_category,
    total_units,
    total_revenue,
    total_gross_profit,
    ROUND(100.0 * total_gross_profit / total_revenue, 2)  AS profit_margin_pct,
    ROUND(100.0 * total_gross_profit
          / (SELECT SUM(total_gross_profit) FROM product_perf), 2) AS gp_share_pct
FROM product_perf
ORDER BY total_gross_profit ASC
LIMIT 5;


--Query B2: performa per lokasi toko, termasuk per toko
SELECT
    st.store_location,
    COUNT(DISTINCT st.store_id)                            AS total_stores,
    SUM(s.units)                                           AS total_units,
    SUM(s.units * p.product_price)                         AS total_revenue,
    SUM(s.units * (p.product_price - p.product_cost))      AS total_gross_profit,
    ROUND(100.0 * SUM(s.units * (p.product_price - p.product_cost))
          / SUM(s.units * p.product_price), 2)             AS profit_margin_pct,
    ROUND(SUM(s.units * (p.product_price - p.product_cost))
          / COUNT(DISTINCT st.store_id), 0)                AS gross_profit_per_store
FROM sales AS s
INNER JOIN products AS p  ON s.product_id = p.product_id
INNER JOIN stores   AS st ON s.store_id   = st.store_id
GROUP BY st.store_location
ORDER BY gross_profit_per_store DESC;


-- Query B3: lima kota teratas per toko
SELECT
    st.store_city,
    COUNT(DISTINCT st.store_id)                            AS total_stores,
    SUM(s.units)                                           AS total_units,
    SUM(s.units * p.product_price)                         AS total_revenue,
    SUM(s.units * (p.product_price - p.product_cost))      AS total_gross_profit,
    ROUND(100.0 * SUM(s.units * (p.product_price - p.product_cost))
          / SUM(s.units * p.product_price), 2)             AS profit_margin_pct,
    ROUND(SUM(s.units * (p.product_price - p.product_cost))
          / COUNT(DISTINCT st.store_id), 0)                AS gross_profit_per_store
FROM sales AS s
INNER JOIN products AS p  ON s.product_id = p.product_id
INNER JOIN stores   AS st ON s.store_id   = st.store_id
GROUP BY st.store_city
ORDER BY gross_profit_per_store DESC
LIMIT 5;


--Query B4: lima toko teratas
SELECT
    st.store_name,
    st.store_city,
    st.store_location,
    SUM(s.units * (p.product_price - p.product_cost))      AS total_gross_profit,
    ROUND(100.0 * SUM(s.units * (p.product_price - p.product_cost))
          / SUM(s.units * p.product_price), 2)             AS profit_margin_pct
FROM sales AS s
INNER JOIN products AS p  ON s.product_id = p.product_id
INNER JOIN stores   AS st ON s.store_id   = st.store_id
GROUP BY st.store_id, st.store_name, st.store_city, st.store_location
ORDER BY total_gross_profit DESC
LIMIT 5;


--======================================================================

--Tahap 3, langkah 6: business queries, kelompok C
--Tujuan: menjawab perbandingan tahun ke tahun (Januari–September), 
--menelusuri produk penyebab perubahan laba, dan menguji "efek Airport" setelah mengontrol kota.

-- Query C1: perbandingan YoY Januari–September
WITH yoy AS (
    SELECT
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2022
                 THEN s.units END)                                         AS units_2022,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2023
                 THEN s.units END)                                         AS units_2023,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2022
                 THEN s.units * p.product_price END)                       AS revenue_2022,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2023
                 THEN s.units * p.product_price END)                       AS revenue_2023,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2022
                 THEN s.units * (p.product_price - p.product_cost) END)    AS gp_2022,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2023
                 THEN s.units * (p.product_price - p.product_cost) END)    AS gp_2023
    FROM sales AS s
    INNER JOIN products AS p ON s.product_id = p.product_id
    WHERE EXTRACT(MONTH FROM s.date) BETWEEN 1 AND 9
)
SELECT
    units_2022, units_2023,
    ROUND(100.0 * (units_2023 - units_2022) / units_2022, 2)        AS units_growth_pct,
    revenue_2022, revenue_2023,
    ROUND(100.0 * (revenue_2023 - revenue_2022) / revenue_2022, 2)  AS revenue_growth_pct,
    gp_2022, gp_2023,
    ROUND(100.0 * (gp_2023 - gp_2022) / gp_2022, 2)                 AS gp_growth_pct,
    ROUND(100.0 * gp_2022 / revenue_2022, 2)                        AS margin_2022_pct,
    ROUND(100.0 * gp_2023 / revenue_2023, 2)                        AS margin_2023_pct
FROM yoy;


-- Query C2: produk penyebab perubahan laba
WITH product_yoy AS (
    SELECT
        p.product_name,
        p.product_category,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2022
                 THEN s.units * (p.product_price - p.product_cost) ELSE 0 END) AS gp_2022,
        SUM(CASE WHEN EXTRACT(YEAR FROM s.date) = 2023
                 THEN s.units * (p.product_price - p.product_cost) ELSE 0 END) AS gp_2023
    FROM sales AS s
    INNER JOIN products AS p ON s.product_id = p.product_id
    WHERE EXTRACT(MONTH FROM s.date) BETWEEN 1 AND 9
    GROUP BY p.product_name, p.product_category
)
SELECT SUM(gp_2023 - gp_2022) AS total_gp_change FROM product_yoy;


-- Query C3: toko Airport vs toko lain di kota yang sama
WITH store_gp AS (
    SELECT
        st.store_id,
        st.store_name,
        st.store_city,
        st.store_location,
        SUM(s.units * (p.product_price - p.product_cost)) AS gross_profit
    FROM sales AS s
    INNER JOIN products AS p  ON s.product_id = p.product_id
    INNER JOIN stores   AS st ON s.store_id   = st.store_id
    GROUP BY st.store_id, st.store_name, st.store_city, st.store_location
)
SELECT
    a.store_name,
    a.store_city,
    a.gross_profit                                          AS airport_gp,
    ROUND(AVG(o.gross_profit), 0)                           AS avg_other_stores_gp,
    ROUND(100.0 * (a.gross_profit / AVG(o.gross_profit) - 1), 1) AS airport_vs_others_pct
FROM store_gp AS a
INNER JOIN store_gp AS o
        ON  o.store_city     = a.store_city
        AND o.store_id      <> a.store_id
        AND o.store_location <> 'Airport'
WHERE a.store_location = 'Airport'
GROUP BY a.store_id, a.store_name, a.store_city, a.gross_profit
ORDER BY airport_vs_others_pct DESC;


--======================================================================

--Tahap 3, langkah 7: business queries, kelompok D (inventaris)

-- Query D1: KPI inventaris
SELECT
    SUM(i.stock_on_hand)                                      AS total_stock_units,
    SUM(i.stock_on_hand * p.product_cost)                     AS inventory_value_cost,
    SUM(i.stock_on_hand * p.product_price)                    AS inventory_value_retail,
    SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)      AS zero_stock_rows,
    ROUND(100.0 * SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)
          / COUNT(*), 2)                                      AS zero_stock_pct,
    ROUND(100.0 * (SUM(i.stock_on_hand * p.product_price)
                 - SUM(i.stock_on_hand * p.product_cost))
          / SUM(i.stock_on_hand * p.product_price), 2)        AS stock_margin_pct
FROM inventory AS i
INNER JOIN products AS p ON i.product_id = p.product_id;


-- Query D2: latihan mandiri per kategori
SELECT
    p.product_category,
    SUM(i.stock_on_hand)                                      AS total_stock_units,
    SUM(i.stock_on_hand * p.product_cost)                     AS inventory_value_cost,
    SUM(i.stock_on_hand * p.product_price)                    AS inventory_value_retail,
    SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)      AS zero_stock_rows,
    ROUND(100.0 * SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)
          / COUNT(*), 2)                                      AS zero_stock_pct,
    ROUND(100.0 * (SUM(i.stock_on_hand * p.product_price)
                 - SUM(i.stock_on_hand * p.product_cost))
          / SUM(i.stock_on_hand * p.product_price), 2)        AS stock_margin_pct
FROM inventory AS i
INNER JOIN products AS p ON i.product_id = p.product_id
GROUP BY p.product_category
ORDER BY inventory_value_cost DESC;


-- Query D3: kombinasi toko–produk tanpa baris stok
SELECT COUNT(*) AS combos_without_inventory_row
FROM stores AS st
CROSS JOIN products AS p
LEFT JOIN inventory AS i
       ON i.store_id = st.store_id
      AND i.product_id = p.product_id
WHERE i.store_id IS NULL;

-- variasi per produk 
SELECT p.product_name, COUNT(*) AS stores_without_inventory_row
FROM stores AS st
CROSS JOIN products AS p
LEFT JOIN inventory AS i
       ON i.store_id = st.store_id AND i.product_id = p.product_id
WHERE i.store_id IS NULL
GROUP BY p.product_name
ORDER BY stores_without_inventory_row DESC, p.product_name;


-- Query D4: apakah kombinasi yang hilang pernah terjual?
WITH missing AS (
    SELECT st.store_id, p.product_id
    FROM stores AS st
    CROSS JOIN products AS p
    LEFT JOIN inventory AS i
           ON i.store_id = st.store_id AND i.product_id = p.product_id
    WHERE i.store_id IS NULL
),
sold_pairs AS (
    SELECT DISTINCT store_id, product_id
    FROM sales
)
SELECT
    COUNT(*)            AS missing_combos,
    COUNT(sp.store_id)  AS missing_combos_with_sales
FROM missing AS m
LEFT JOIN sold_pairs AS sp
       ON sp.store_id = m.store_id AND sp.product_id = m.product_id;


-- Query D5: stok nol dan Colorbuds
SELECT
    p.product_name,
    SUM(i.stock_on_hand)                                       AS total_stock_units,
    COUNT(*)                                                   AS inventory_rows,
    SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)       AS zero_stock_rows,
    ROUND(100.0 * SUM(CASE WHEN i.stock_on_hand = 0 THEN 1 ELSE 0 END)
          / COUNT(*), 2)                                       AS zero_stock_pct
FROM inventory AS i
INNER JOIN products AS p ON i.product_id = p.product_id
--WHERE p.product_name = 'Colorbuds'
GROUP BY p.product_name
ORDER BY zero_stock_pct DESC, p.product_name
LIMIT 5;


-- Query D6: perkiraan lama stok bertahan per produk
WITH stock AS (
    SELECT product_id, SUM(stock_on_hand) AS stock_units
    FROM inventory
    GROUP BY product_id
),
sold AS (
    SELECT product_id, SUM(units) AS units_2023
    FROM sales
    WHERE date BETWEEN DATE '2023-01-01' AND DATE '2023-09-30'
    GROUP BY product_id
)
SELECT
    p.product_name,
    p.product_category,
    st.stock_units,
    so.units_2023,
    ROUND(st.stock_units * 273.0 / so.units_2023, 1) AS stock_cover_days
FROM products AS p
INNER JOIN stock AS st ON st.product_id = p.product_id
INNER JOIN sold  AS so ON so.product_id = p.product_id
ORDER BY stock_cover_days ASC
LIMIT 5;


-- Tugas: query D7
-- apakah penjualannya masih baru-baru ini (data stok hilang) atau sudah lama berhenti (kemungkinan produk ditarik)?
WITH missing AS (
    SELECT st.store_id, p.product_id
    FROM stores AS st
    CROSS JOIN products AS p
    LEFT JOIN inventory AS i
           ON i.store_id = st.store_id AND i.product_id = p.product_id
    WHERE i.store_id IS NULL
),
pair_sales AS (
    SELECT store_id, product_id, MAX(date) AS last_sale_date
    FROM sales
    GROUP BY store_id, product_id
)
SELECT
    COUNT(*)                                                                AS combos_with_sales,
    SUM(CASE WHEN ps.last_sale_date >= DATE '2023-07-01' THEN 1 ELSE 0 END) AS last_sale_jul_sep_2023,
    SUM(CASE WHEN ps.last_sale_date <  DATE '2023-01-01' THEN 1 ELSE 0 END) AS last_sale_in_2022
FROM missing AS m
INNER JOIN pair_sales AS ps
        ON ps.store_id = m.store_id AND ps.product_id = m.product_id;