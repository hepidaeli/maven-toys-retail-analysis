\copy calendar (date) FROM 'D:/Maven-Toys-Retail-Analysis/Dataset_Working/calendar_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy stores (store_id, store_name, store_city, store_location, store_open_date) FROM 'D:/Maven-Toys-Retail-Analysis/Dataset_Working/stores_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy products (product_id, product_name, product_category, product_cost, product_price) FROM 'D:/Maven-Toys-Retail-Analysis/Dataset_Working/products_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy sales (sale_id, date, store_id, product_id, units) FROM 'D:/Maven-Toys-Retail-Analysis/Dataset_Working/sales_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy inventory (store_id, product_id, stock_on_hand) FROM 'D:/Maven-Toys-Retail-Analysis/Dataset_Working/inventory_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')


--Verifikasi 1: jumlah baris
SELECT 'calendar'  AS tabel, COUNT(*) AS jumlah_baris FROM calendar
UNION ALL
SELECT 'stores',    COUNT(*) FROM stores
UNION ALL
SELECT 'products',  COUNT(*) FROM products
UNION ALL
SELECT 'sales',     COUNT(*) FROM sales
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;

-- Verifikasi 2: join tidak menduplikasi transaksi
SELECT COUNT(*) AS jumlah_baris_setelah_join
FROM sales AS s
INNER JOIN products AS p
        ON s.product_id = p.product_id;
		
-- Verifikasi 3: KPI dari SQL vs benchmark Excel
SELECT
    SUM(s.units)                                       AS total_units,
    SUM(s.units * p.product_price)                     AS total_revenue,
    SUM(s.units * p.product_cost)                      AS total_cogs,
    SUM(s.units * (p.product_price - p.product_cost))  AS total_gross_profit,
    ROUND(100.0 * SUM(s.units * (p.product_price - p.product_cost))
          / SUM(s.units * p.product_price), 2)         AS profit_margin_pct
FROM sales AS s
INNER JOIN products AS p
        ON s.product_id = p.product_id;