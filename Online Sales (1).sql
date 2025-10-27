CREATE DATABASE sales;
USE sales;

SELECT * FROM sales_data;

SELECT 
    EXTRACT(YEAR FROM `date`) AS year,
    EXTRACT(MONTH FROM `date`) AS month,
    SUM(`amount`) AS total_revenue,
    SUM(`sold`) AS total_units_sold,
    COUNT(DISTINCT `id`) AS total_transactions
FROM sales_data
GROUP BY EXTRACT(YEAR FROM `date`), EXTRACT(MONTH FROM `date`)
ORDER BY year, month
LIMIT 0, 1000;

