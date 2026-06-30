# Cleaning Decisions Log

## Date: [your date]

### Decisions Made
1. Column names normalized to snake_case (lowercase, underscores, no special chars)
2. order_date parsed to datetime; year/month/quarter/day_of_week extracted
3. Duplicate rows dropped (check output for count)
4. Negative profit rows RETAINED — represent loss-making deals, analytically valuable
5. Discount > 1 rows flagged but retained — may represent special contract pricing
6. Zero-sales rows checked — if any found, retain unless clearly erroneous

### Features Engineered
- `profit_margin_pct` — profit as % of sales, key business metric
- `discount_band` — categorical grouping: No Discount / Low / Medium / High
- `revenue_tier` — quartile-based order size: Low / Mid / High / Premium
- `is_loss` — boolean flag for loss-making transactions

### Assumptions
- Sales and Profit figures are in USD
- Each row = one order line item
- Customer names are as-is from source; no deduplication applied