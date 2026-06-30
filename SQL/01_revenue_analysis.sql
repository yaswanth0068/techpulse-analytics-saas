
-- ============================================================
-- SCRIPT 01: Revenue & Profit Overview
-- TechPulse IT Services Analytics
-- ============================================================

-- 1A. Yearly Revenue & Profit Trend
WITH yearly AS (
    SELECT
        order_year,
        ROUND(SUM(sales), 2)                          AS total_sales,
        ROUND(SUM(profit), 2)                         AS total_profit,
        ROUND(SUM(profit) * 100.0 / SUM(sales), 2)   AS profit_margin_pct,
        COUNT(DISTINCT order_id)                       AS total_orders,
        COUNT(DISTINCT customer)                       AS active_customers
    FROM saas_sales
    GROUP BY order_year
),
yoy AS (
    SELECT
        order_year,
        total_sales,
        total_profit,
        profit_margin_pct,
        total_orders,
        active_customers,
        LAG(total_sales) OVER (ORDER BY order_year)   AS prev_year_sales,
        ROUND(
            (total_sales - LAG(total_sales) OVER (ORDER BY order_year))
            * 100.0 / LAG(total_sales) OVER (ORDER BY order_year), 2
        )                                              AS yoy_sales_growth_pct
    FROM yearly
)
SELECT * FROM yoy;
