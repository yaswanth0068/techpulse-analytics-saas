
-- ============================================================
-- SCRIPT 03: Product & Region Analysis
-- TechPulse IT Services Analytics
-- ============================================================

-- 3A. Product Performance Summary
WITH product_stats AS (
    SELECT
        product,
        ROUND(SUM(sales), 2)                            AS total_sales,
        ROUND(SUM(profit), 2)                           AS total_profit,
        ROUND(SUM(profit) * 100.0 / SUM(sales), 2)     AS profit_margin_pct,
        COUNT(DISTINCT order_id)                         AS total_orders,
        COUNT(DISTINCT customer)                         AS unique_customers,
        ROUND(AVG(discount), 3)                          AS avg_discount,
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)     AS loss_orders,
        ROUND(
            SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0
            / COUNT(*), 1
        )                                                AS loss_rate_pct
    FROM saas_sales
    GROUP BY product
),
-- 3B. Region x Industry Revenue Breakdown
region_industry AS (
    SELECT
        region,
        industry,
        ROUND(SUM(sales), 2)                            AS total_sales,
        ROUND(SUM(profit), 2)                           AS total_profit,
        ROUND(SUM(profit) * 100.0 / SUM(sales), 2)     AS profit_margin_pct,
        COUNT(DISTINCT customer)                         AS unique_customers,
        RANK() OVER (
            PARTITION BY region ORDER BY SUM(sales) DESC
        )                                                AS rank_within_region
    FROM saas_sales
    GROUP BY region, industry
)
SELECT 'PRODUCT' AS analysis_type,
       product AS dimension,
       total_sales, total_profit, profit_margin_pct,
       total_orders, unique_customers, avg_discount,
       loss_orders, loss_rate_pct,
       NULL AS rank_within_region
FROM product_stats

UNION ALL

SELECT 'REGION_INDUSTRY' AS analysis_type,
       region || ' | ' || industry AS dimension,
       total_sales, total_profit, profit_margin_pct,
       NULL, unique_customers, NULL,
       NULL, NULL,
       rank_within_region
FROM region_industry
ORDER BY analysis_type, total_sales DESC;
