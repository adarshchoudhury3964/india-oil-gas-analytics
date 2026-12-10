-- CREATE DATABASE india_oil_gas;
USE india_oil_gas;
-- SELECT COUNT(*) FROM crude_basket_prices;
-- SELECT COUNT(*) FROM natural_gas_consumption;
-- SELECT * FROM crude_basket_prices LIMIT 10;
-- SELECT financial_year, month_name, crude_basket_usd_bbl FROM crude_basket_prices WHERE crude_basket_usd_bbl > 100 ORDER BY crude_basket_usd_bbl DESC LIMIT 10;
-- SELECT financial_year, ROUND (AVG (crude_basket_usd_bbl),2) AS avg_crude_price, 
-- ROUND (MAX(crude_basket_usd_bbl),2) AS peak_crude_price
-- FROM crude_basket_prices
-- GROUP BY financial_year
-- SELECT * FROM crude_basket_prices;
-- SELECT * FROM  natural_gas_consumption;
-- SELECT 
-- c.financial_year,
-- c.month_name,
-- c.month_date,
-- c.crude_basket_usd_bbl,
-- g.net_production_mmscm,
-- g.lng_import_mmscm,
-- g.total_consumption_mmscm,
-- ROUND ((g.lng_import_mmscm/g.total_consumption_mmscm) * 100 ,2) AS lng_import_dependecy_pct
-- FROM crude_basket_prices c
-- INNER JOIN natural_gas_consumption g 
-- ON c.month_date = g.month_date
-- ORDER BY c.month_date DESC

-- CREATE OR REPLACE VIEW vw_india_oil_gas_monthly AS
-- SELECT 
--     c.financial_year,
--     c.month_name,
--     c.month_num,
--     c.calendar_year,
--     c.month_date,
--     c.crude_basket_usd_bbl,
--     CASE 
--         WHEN c.crude_basket_usd_bbl >= 90 THEN 'High Price (>= $90)'
--         WHEN c.crude_basket_usd_bbl >= 60 THEN 'Moderate Price ($60-$89)'
--         ELSE 'Low Price (<$60)'
--     END AS price_regime,
--     g.net_production_mmscm,
--     g.lng_import_mmscm,
--     g.total_consumption_mmscm,
--     ROUND((g.lng_import_mmscm / g.total_consumption_mmscm) * 100, 2) AS lng_import_dependency_pct
-- FROM crude_basket_prices c
-- INNER JOIN natural_gas_consumption g
--     ON c.month_date = g.month_date;
SELECT * FROM vw_india_oil_gas_monthly;






