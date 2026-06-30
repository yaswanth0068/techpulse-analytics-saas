# Problem Statement — TechPulse IT Services Analytics

## Business Context
TechPulse is a mid-size IT Services and SaaS solutions provider operating across
multiple regions and enterprise client segments. Leadership needs a unified analytics
layer to understand revenue health, identify profitable vs. loss-making service lines,
and flag at-risk accounts before contract renewal cycles.

## Business Problem
The company currently lacks a consolidated view of:
- Which products and regions drive profit vs. erode margin
- How discount strategies impact overall revenue quality
- Which customer segments have high revenue but poor retention signals
- How operational efficiency (order volume, deal size) trends over time

## Analytical Objectives
1. Perform revenue, profit, and discount analysis across products, segments, and regions
2. Identify top and bottom performing accounts and product lines
3. Build a customer health score based on sales behavior signals
4. Deliver an executive dashboard for leadership and a detailed analyst report

## Success Metrics
- Clear identification of top 20% clients driving 80% revenue (Pareto)
- Quantified impact of discounting on profit margins
- Actionable regional performance comparison
- Predictive customer health tier (High / Medium / At-Risk)

## Stakeholders
- VP of Sales (revenue & pipeline view)
- Head of Customer Success (retention & health signals)
- CFO (margin & profitability view)
- Data & Analytics team (technical reproducibility)

## Dataset
- Source: AWS SaaS Sales Dataset (Kaggle)
- Rows: ~9,994 sales orders
- Period: Multi-year transactional data
- Key fields: Order Date, Customer, Segment, Region, Product, Sales, Profit, Discount, Quantity