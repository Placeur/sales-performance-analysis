/*
===========================================================
SALES PERFORMANCE ANALYSIS
MySQL + Power BI Portfolio Project
===========================================================

Purpose:
Prepare, validate, clean and analyze a sales pipeline dataset
before connecting it to Power BI.

Main tables:
- sales_pipeline
- sales_teams
- accounts
- products
===========================================================
*/


-- =========================================================
-- 1. DATABASE SETUP
-- =========================================================

CREATE DATABASE IF NOT EXISTS sales_analysis;

USE sales_analysis;


/*
The source CSV files were imported into MySQL using
MySQL Workbench's Table Data Import Wizard.
*/


-- =========================================================
-- 2. INITIAL DATA VALIDATION
-- =========================================================

-- Validate total sales pipeline records

SELECT
    COUNT(*) AS total_registros
FROM sales_pipeline;


-- Validate opportunity IDs

SELECT
    COUNT(*) AS total_filas,
    COUNT(DISTINCT opportunity_id) AS ids_unicos
FROM sales_pipeline;


-- Check missing close dates

SELECT
    COUNT(*) AS registros_sin_fecha
FROM sales_pipeline
WHERE close_date IS NULL;


-- Inspect deal stages

SELECT
    deal_stage,
    COUNT(*) AS cantidad_oportunidades
FROM sales_pipeline
GROUP BY deal_stage
ORDER BY cantidad_oportunidades DESC;


-- Validate number of records across tables

SELECT COUNT(*) AS total_sales_teams
FROM sales_teams;

SELECT COUNT(*) AS total_sales_pipeline
FROM sales_pipeline;

SELECT COUNT(*) AS total_accounts
FROM accounts;

SELECT COUNT(*) AS total_products
FROM products;


/*
===========================================================
3. RELATIONSHIP VALIDATION
===========================================================
*/


-- Check if every sales agent in the pipeline exists
-- in the sales team dimension

SELECT DISTINCT
    sp.sales_agent
FROM sales_pipeline sp
LEFT JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent
WHERE st.sales_agent IS NULL;


-- Check if every account in the pipeline exists
-- in the accounts table

SELECT DISTINCT
    sp.account
FROM sales_pipeline sp
LEFT JOIN accounts a
    ON sp.account = a.account
WHERE sp.account IS NOT NULL
  AND a.account IS NULL;


-- Check if every product in the pipeline exists
-- in the products table

SELECT DISTINCT
    sp.product
FROM sales_pipeline sp
LEFT JOIN products p
    ON sp.product = p.product
WHERE p.product IS NULL;


/*
===========================================================
4. DATA CLEANING
===========================================================
*/


-- A product naming inconsistency was detected:
-- sales_pipeline = 'GTXPro'
-- products       = 'GTX Pro'

-- Inspect similar product names

SELECT DISTINCT
    product
FROM products
WHERE product LIKE '%GTX%';

SELECT DISTINCT
    product
FROM sales_pipeline
WHERE product LIKE '%GTX%';


-- Measure the number of affected pipeline records

SELECT
    COUNT(*) AS registros_afectados
FROM sales_pipeline
WHERE product = 'GTXPro';


-- Temporarily disable safe updates to correct the value

SET SQL_SAFE_UPDATES = 0;

UPDATE sales_pipeline
SET product = 'GTX Pro'
WHERE product = 'GTXPro';

SET SQL_SAFE_UPDATES = 1;


-- Confirm that no incorrect values remain

SELECT
    COUNT(*) AS registros_incorrectos
FROM sales_pipeline
WHERE product = 'GTXPro';


-- Validate product relationship again after cleaning

SELECT DISTINCT
    sp.product
FROM sales_pipeline sp
LEFT JOIN products p
    ON sp.product = p.product
WHERE p.product IS NULL;


/*
===========================================================
5. BUSINESS ANALYSIS
===========================================================
*/


-- ---------------------------------------------------------
-- 1. Which manager is responsible for each opportunity?
-- ---------------------------------------------------------

SELECT
    sp.opportunity_id,
    sp.sales_agent,
    st.manager,
    sp.product,
    sp.close_value
FROM sales_pipeline sp
INNER JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent;


-- ---------------------------------------------------------
-- 2. How much revenue did each manager generate?
-- ---------------------------------------------------------

SELECT
    st.manager,
    SUM(sp.close_value) AS ventas_totales
FROM sales_pipeline sp
INNER JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent
WHERE sp.deal_stage = 'Won'
GROUP BY st.manager
ORDER BY ventas_totales DESC;


-- ---------------------------------------------------------
-- 3. Which sales agent generated the most revenue?
-- ---------------------------------------------------------

SELECT
    sp.sales_agent,
    SUM(sp.close_value) AS ventas_totales
FROM sales_pipeline sp
WHERE sp.deal_stage = 'Won'
GROUP BY sp.sales_agent
ORDER BY ventas_totales DESC;


-- ---------------------------------------------------------
-- 4. Which regional office generated the most revenue?
-- ---------------------------------------------------------

SELECT
    st.regional_office,
    SUM(sp.close_value) AS ventas_totales
FROM sales_pipeline sp
INNER JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent
WHERE sp.deal_stage = 'Won'
GROUP BY st.regional_office
ORDER BY ventas_totales DESC;


-- ---------------------------------------------------------
-- 5. Which product generated the most revenue?
-- ---------------------------------------------------------

SELECT
    product,
    SUM(close_value) AS ventas_totales
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY product
ORDER BY ventas_totales DESC;


-- ---------------------------------------------------------
-- 6. Which accounts generated the most revenue?
--    Includes sector and office location.
-- ---------------------------------------------------------

SELECT
    sp.account,
    a.sector,
    a.office_location,
    SUM(sp.close_value) AS ventas_totales
FROM sales_pipeline sp
INNER JOIN accounts a
    ON sp.account = a.account
WHERE sp.deal_stage = 'Won'
GROUP BY
    sp.account,
    a.sector,
    a.office_location
ORDER BY ventas_totales DESC;


-- ---------------------------------------------------------
-- 7. What is the closing rate for each sales agent?
-- ---------------------------------------------------------

SELECT
    sales_agent,
    COUNT(*) AS oportunidades_cerradas,

    SUM(
        CASE
            WHEN deal_stage = 'Won' THEN 1
            ELSE 0
        END
    ) AS oportunidades_ganadas,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN deal_stage = 'Won' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS tasa_cierre_porcentaje

FROM sales_pipeline
WHERE deal_stage IN ('Won', 'Lost')
GROUP BY sales_agent
ORDER BY tasa_cierre_porcentaje DESC;


-- ---------------------------------------------------------
-- 8. How many opportunities are in each pipeline stage?
-- ---------------------------------------------------------

SELECT
    deal_stage,
    COUNT(*) AS cantidad_oportunidades
FROM sales_pipeline
GROUP BY deal_stage
ORDER BY cantidad_oportunidades DESC;


-- ---------------------------------------------------------
-- 9. How did revenue evolve month by month?
-- ---------------------------------------------------------

SELECT
    YEAR(close_date) AS anio,
    MONTH(close_date) AS mes,
    SUM(close_value) AS ventas_totales
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY
    YEAR(close_date),
    MONTH(close_date)
ORDER BY
    anio,
    mes;


-- ---------------------------------------------------------
-- 10. What is the average deal size for each sales agent?
-- ---------------------------------------------------------

SELECT
    sales_agent,
    COUNT(*) AS ventas_ganadas,
    SUM(close_value) AS ventas_totales,
    ROUND(AVG(close_value), 2) AS ticket_promedio
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY sales_agent
ORDER BY ticket_promedio DESC;

-- SQL queries used for data exploration and analysis
