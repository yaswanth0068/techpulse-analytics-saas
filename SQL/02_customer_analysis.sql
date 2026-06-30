
-- ============================================================
-- SCRIPT 02: Customer Analysis
-- TechPulse IT Services Analytics
-- ============================================================

-- 2A. Customer Revenue Ranking with Pareto Flag
WITH customer_revenue AS (
    SELECT
        customer,
        segment,
        industry,
        region,
        ROUND(SUM(sales), 2)                            AS total_sales,
        ROUND(SUM(profit), 2)                           AS total_profit,
        ROUND(SUM(profit) * 100.0 / SUM(sales), 2)     AS profit_margin_pct,
        COUNT(DISTINCT order_id)                         AS total_orders,
        ROUND(AVG(discount), 3)                          AS avg_discount,
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)     AS loss_orders,
        MIN(order_date)                                  AS first_order,
        MAX(order_date)                                  AS last_order
    FROM saas_sales
    GROUP BY customer, segment, industry, region
),
ranked AS (
    SELECT *,
        RANK() OVER (ORDER BY total_sales DESC)          AS revenue_rank,
        ROUND(
            SUM(total_sales) OVER (ORDER BY total_sales DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
            * 100.0 / SUM(total_sales) OVER (), 2
        )                                                AS cumulative_revenue_pct
    FROM customer_revenue
)
SELECT *,
    CASE WHEN cumulative_revenue_pct <= 80 THEN 'Top 80%'
         ELSE 'Tail 20%' END                             AS pareto_flag
FROM ranked
ORDER BY revenue_rank;
