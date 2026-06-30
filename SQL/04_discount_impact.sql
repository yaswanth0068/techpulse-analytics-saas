
-- ============================================================
-- SCRIPT 04: Discount Impact Analysis
-- TechPulse IT Services Analytics
-- ============================================================

-- 4A. Profit & Loss by Discount Band
WITH discount_summary AS (
    SELECT
        discount_band,
        COUNT(*)                                         AS total_orders,
        ROUND(SUM(sales), 2)                             AS total_sales,
        ROUND(SUM(profit), 2)                            AS total_profit,
        ROUND(AVG(profit), 2)                            AS avg_profit_per_order,
        ROUND(SUM(profit) * 100.0 / SUM(sales), 2)      AS profit_margin_pct,
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)      AS loss_orders,
        ROUND(
            SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0
            / COUNT(*), 1
        )                                                 AS loss_rate_pct
    FROM saas_sales
    GROUP BY discount_band
),
-- 4B. High-Discount Loss Leaders (customers bleeding margin)
high_discount_customers AS (
    SELECT
        customer,
        segment,
        industry,
        discount_band,
        COUNT(*)                                          AS orders,
        ROUND(SUM(sales), 2)                              AS total_sales,
        ROUND(SUM(profit), 2)                             AS total_profit,
        ROUND(AVG(discount) * 100, 1)                     AS avg_discount_pct
    FROM saas_sales
    WHERE discount_band = 'High (41%+)'
    GROUP BY customer, segment, industry, discount_band
    ORDER BY total_profit ASC
    LIMIT 10
)
SELECT 'DISCOUNT_BAND_SUMMARY' AS analysis_type,
       discount_band AS dimension,
       total_orders, total_sales, total_profit,
       avg_profit_per_order, profit_margin_pct,
       loss_orders, loss_rate_pct,
       NULL AS avg_discount_pct
FROM discount_summary

UNION ALL

SELECT 'HIGH_DISC_CUSTOMERS' AS analysis_type,
       customer AS dimension,
       orders, total_sales, total_profit,
       NULL, NULL,
       NULL, NULL,
       avg_discount_pct
FROM high_discount_customers
ORDER BY analysis_type;
