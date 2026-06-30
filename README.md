# TechPulse IT Services Analytics

**Revenue, Retention & Growth Intelligence for a B2B SaaS/IT Services Company**

![Status](https://img.shields.io/badge/status-complete-success)
![Python](https://img.shields.io/badge/python-3.11-blue)
![Power BI](https://img.shields.io/badge/PowerBI-dashboard-yellow)

---

## 📌 Project Overview

TechPulse is a mid-size IT Services and SaaS solutions provider operating across
3 regions, 10 industries, and 99 enterprise clients. This project analyzes 4 years
(2020–2023) of transactional sales data to answer a critical business question:
**why is revenue growing while profit margins are slipping — and which customers
are quietly bleeding the company money?**

The project delivers a full analytics stack: cleaned data, SQL-based business
analysis, exploratory Python analysis, a custom customer health scoring model,
an interactive Power BI dashboard, and a stakeholder-ready Excel report.

---

## 🎯 Business Questions Answered

1. Which service lines and client segments drive the most revenue, and where is growth accelerating or declining?
2. How does discounting strategy impact profitability across the customer base?
3. Which clients are high-value but at-risk, and what early warning signals predict churn?
4. How efficient are sales operations across regions and industries?

---

## 🔑 Key Findings

- **Revenue grew 51.6%** from $484K (2020) to $734K (2023), but **profit margin slipped** from 13.43% to 12.74% in the final year
- **High discounts (41%+) have a 100% loss rate** — every single deal in this band loses money
- **Medium discounts (21-40%) have a 90.2% loss rate** — nearly as damaging
- **18.7% of all orders (1,871 of 9,994) are loss-making**
- Of 99 customers, **only 16 are "Healthy"** by a custom 5-dimension health score; **19 are Critical**
- Top revenue customer (Anthem) has a **-8.23% profit margin** — a high-revenue, high-risk account

---

## 🛠️ Tech Stack

| Layer | Tools |
|-------|-------|
| Data Cleaning & Feature Engineering | Python (pandas, numpy) |
| Business Analysis | SQL (SQLite — CTEs, window functions, joins) |
| EDA & Statistical Analysis | Python (matplotlib, seaborn) |
| Customer Health Scoring | Python (scikit-learn, custom weighted model) |
| Dashboard | Power BI (DAX, data modeling, conditional formatting) |
| Stakeholder Reporting | Excel (openpyxl — pivots, conditional formatting, charts) |

---

## 📊 Customer Health Scoring Model

A custom weighted scoring model (0–100 scale) evaluates every customer across
5 dimensions:

| Dimension | Weight | Logic |
|-----------|--------|-------|
| Profit Margin | 25% | Higher margin = healthier |
| Revenue Consistency | 20% | Active across more years = more loyal |
| Discount Dependency | 20% | Lower discount reliance = less price-sensitive |
| Loss Order Rate | 20% | Fewer loss-making orders = safer account |
| Revenue Size | 15% | Larger accounts weighted slightly higher |

Customers are tiered into **Healthy (≥50) / At-Risk (28-49) / Critical (<28)**.

---

## 📁 Project Structure
Project_1/
├── Dataset/              -> Raw and cleaned data
├── Documentation/        -> Problem statement, roadmap, notes
├── Jupyter_Notebooks/    -> Cleaning, SQL, EDA, health scoring, Excel build
├── SQL/                  -> 4 analysis scripts (CTEs, window functions)
├── PowerBI/               -> Interactive 4-page dashboard
├── Outputs/              -> CSV, Excel, predictions, visualizations
├── Images/               -> EDA charts, model charts, dashboard screenshots
├── Models/               -> Health scoring model artifacts
├── Reports/              -> Executive summary, final report, presentation
└── Submission/           -> Final polished deliverables

---

## 🚀 How to Reproduce

```bash
pip install -r requirements.txt
```

Run notebooks in order:
1. `01_data_cleaning.ipynb`
2. `02_sql_analysis.ipynb`
3. `03_eda_analysis.ipynb`
4. `04_customer_health_scoring.ipynb`
5. `05_excel_summary.ipynb`

Open `PowerBI/techpulse_dashboard.pbix` in Power BI Desktop to explore the interactive dashboard.

---

## 📈 Dashboard Preview

See `Images/Dashboard/` for full screenshots of all 4 pages:
Executive Overview · Customer Health · Product & Discount Analysis · Regional Deep Dive

---

## 👤 Author

**Yaswanth** — Data Analytics Portfolio Project
[LinkedIn: https://www.linkedin.com/in/yaswanthgunda0068] · [GitHub: https://github.com/yaswanth0068/]