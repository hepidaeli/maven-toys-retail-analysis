-- 01_create_tables.sql
-- Maven Toys Retail Analysis: create tables (run on database maven_toys)

DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS calendar;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS stores;

CREATE TABLE stores (
    store_id        INTEGER PRIMARY KEY,
    store_name      TEXT    NOT NULL,
    store_city      TEXT    NOT NULL,
    store_location  TEXT    NOT NULL,
    store_open_date DATE    NOT NULL
);

CREATE TABLE products (
    product_id       INTEGER PRIMARY KEY,
    product_name     TEXT    NOT NULL,
    product_category TEXT    NOT NULL,
    product_cost     NUMERIC(8,2) NOT NULL CHECK (product_cost > 0),
    product_price    NUMERIC(8,2) NOT NULL CHECK (product_price > 0)
);

CREATE TABLE calendar (
    date DATE PRIMARY KEY
);

CREATE TABLE sales (
    sale_id    INTEGER PRIMARY KEY,
    date       DATE    NOT NULL REFERENCES calendar (date),
    store_id   INTEGER NOT NULL REFERENCES stores (store_id),
    product_id INTEGER NOT NULL REFERENCES products (product_id),
    units      INTEGER NOT NULL CHECK (units > 0)
);

CREATE TABLE inventory (
    store_id      INTEGER NOT NULL REFERENCES stores (store_id),
    product_id    INTEGER NOT NULL REFERENCES products (product_id),
    stock_on_hand INTEGER NOT NULL CHECK (stock_on_hand >= 0),
    PRIMARY KEY (store_id, product_id)
);