# Final Report
## TechPulse IT Services Analytics — Revenue, Retention & Growth Intelligence

---

## 1. Introduction

### 1.1 Background
TechPulse is a mid-size IT Services and SaaS solutions provider serving 99
enterprise clients across 3 regions (AMER, EMEA, APJ) and 10 industries. This
project analyzes four years of transactional sales data (2020–2023) to give
leadership a unified view of revenue health, profitability, and customer risk.

### 1.2 Objectives
1. Quantify revenue and profit trends across products, regions, and segments
2. Identify the relationship between discounting strategy and profitability
3. Build a customer health scoring model to flag at-risk accounts
4. Deliver dashboard and reporting tools for ongoing business monitoring

### 1.3 Dataset
- **Source:** AWS SaaS Sales Dataset (Kaggle)
- **Volume:** 9,994 order line items
- **Period:** January 2020 – December 2023
- **Dimensions:** 99 customers, 14 products, 10 industries, 3 regions, 12 subregions

---

## 2. Methodology

### 2.1 Data Cleaning (Python)
Raw data was audited for nulls, duplicates, and type inconsistencies — none
were found. Column names were standardized to snake_case. Four engineered
features were added: `profit_margin_pct`, `discount_band`, `revenue_tier`,
and `is_loss`. Negative-profit rows were retained as valid loss-making
transactions rather than treated as errors.

### 2.2 SQL Analysis (SQLite)
Four analytical scripts were built using CTEs and window functions:
- Yearly revenue trend with YoY growth (LAG window function)
- Customer revenue ranking with Pareto analysis (cumulative SUM window function)
- Product and region/industry performance breakdown
- Discount band impact analysis with high-discount customer identification

### 2.3 Exploratory Data Analysis (Python)
Nine visualizations were produced covering yearly and monthly revenue trends,
discount band profitability, product performance, regional heatmaps, top
customer analysis, industry loss rates, and quarterly seasonality.

### 2.4 Customer Health Scoring Model
A custom, fully explainable weighted scoring model was built (no black-box
ML) using MinMax-scaled features across five dimensions:

| Dimension | Weight |
|-----------|--------|
| Profit Margin | 25% |
| Revenue Consistency (years active) | 20% |
| Discount Dependency (inverted) | 20% |
| Loss Order Rate (inverted) | 20% |
| Revenue Size | 15% |

Final scores (0–100) were tiered: Healthy (≥50), At-Risk (28–49), Critical (<28).

### 2.5 Dashboard & Reporting
A 4-page Power BI dashboard was built with a star-schema data model (DimDate
table, DAX measures including YoY growth) covering Executive Overview, Customer
Health, Product & Discount Analysis, and Regional Deep Dive. A parallel Excel
workbook was built using openpyxl with conditional formatting and embedded
charts for stakeholders who prefer static reporting.

---

## 3. Key Findings

### 3.1 Revenue & Profit Trend
Revenue grew every year except 2021 (-2.83%, likely pandemic-related slowdown),
recovering strongly in 2022 (+29.32%) and 2023 (+20.62%). However, profit margin
peaked in 2022 (13.43%) and declined in 2023 (12.74%) despite record revenue —
the first sign of a structural profitability problem.

### 3.2 Discounting Is the Core Driver of Losses
| Discount Band | Orders | Profit Margin | Loss Rate |
|---|---|---|---|
| No Discount | 4,798 | 29.51% | 0.0% |
| Low (1-20%) | 3,803 | 11.91% | 13.8% |
| Medium (21-40%) | 460 | -15.30% | 90.2% |
| High (41%+) | 933 | -77.40% | 100.0% |

This is the single clearest pattern in the dataset: profitability and discount
level are almost perfectly inversely correlated.

### 3.3 Customer Concentration & Risk
The top 10 customers by revenue account for roughly 10% of cumulative revenue
(Pareto analysis), but several top-10 accounts — including the #1 customer,
Anthem — carry negative profit margins. High revenue does not equal high health.

### 3.4 Customer Health Distribution
Of 99 customers: 16 Healthy, 64 At-Risk, 19 Critical. Average health score:
38.5/100. The healthiest customer (Trafigura Group, 72.0) and unhealthiest
(Citigroup, 3.0) differ almost entirely on discount dependency and loss rate,
not on revenue size — confirming discounting, not deal size, is the primary
health driver.

### 3.5 Product & Industry Performance
ContactMatcher and Support are the highest-volume products. Finance is the
leading industry by revenue. (See `Outputs/CSV/03_product_region_analysis.csv`
for full breakdown.)

---

## 4. Recommendations

1. Implement a discount approval threshold at 20% — anything above requires
   management sign-off
2. Build a Customer Success workflow triggered by health score drops below 35
3. Conduct account reviews for all 19 Critical-tier customers before next
   renewal
4. Investigate root cause of 2021 revenue dip to rule out recurring seasonal risk
5. Use the health score model as a recurring (quarterly) monitoring tool, not
   a one-time analysis

---

## 5. Limitations

- Health scoring weights were assigned based on business judgment, not
  statistically optimized against actual churn outcomes (no churn/cancellation
  field exists in the source data)
- Analysis is transactional (order-level), not subscription-based — true SaaS
  metrics like MRR/ARR and churn rate could not be directly calculated
- Four-year window may not fully capture seasonal or multi-year contract cycles

---

## 6. Conclusion

TechPulse's growth story is real, but it is being undermined by undisciplined
discounting. The data shows a clear, actionable lever: tightening discount
policy would convert a meaningful share of currently loss-making orders into
profitable ones, without needing a single new customer. The customer health
model gives Customer Success a prioritized, defensible list of accounts to
engage before the next renewal cycle.