# E-commerce Operations Intelligence

**What is hurting customer satisfaction in this marketplace: late deliveries, weak categories, bad sellers, or geography?**

An end-to-end data analysis of **99,441 real orders** from Olist, a Brazilian e-commerce marketplace (2016–2018), built with Python/pandas, SQL (DuckDB), Power BI, and Excel. Every result was computed twice — once in pandas and once in SQL — and cross-checked until both agreed.

## Key findings

* **Late delivery is expensive.** 8.1% of delivered orders arrived late. On-time orders average **4.29 stars**; late orders average **2.57** — a 1.73-star cost, with a clear dose-response: 1–3 days late → 3.29, 4–7 days → 2.10, 8+ days → 1.71.
* **The problem is concentrated in sellers.** Among sellers with 50+ orders, the median late rate is 6.8%, but the worst reach 21–30%. The priority case is a seller with 389 orders at 23% late: *volume × lateness* is what moves the platform average.
* **Geography matters too.** Late rates by customer state range from 19.7% (Maranhão) and 15.3% (Ceará) in the Northeast down to 5.0% (Paraná) and 5.9% (São Paulo). Rio de Janeiro is 13.5% late across 12,350 orders — a high-volume problem, not just a remote-region one.
* **Category explains little.** Late rates by product category range only from 5.5% (luggage) to 9.8% (electronics), measured at order-category level. Compared with sellers (0–30%) and states (5.0–19.7%), product category is not where the money should go.
* **The business grew, then plateaued.** Product revenue on delivered orders totals R$13.22M, with an average order value of R$137.04 and freight adding 16.6% on top of product price. Monthly revenue grew through 2017, peaked at ~R$988k in November 2017 (Black Friday), and stabilized around R$826k–R$978k per month in 2018.

## Recommendations

1. **Seller management first.** Review, support, or penalize the worst sellers; a small tail drives a disproportionate share of late orders.
2. **Regional logistics.** Adjust delivery promises and carriers for the Northeast (MA, CE, BA) and Rio de Janeiro, where lateness is high at scale.
3. **Do not invest in category fixes.** The data does not support it.

## Dashboard

Power BI dashboard with three pages: executive summary, operations diagnosis, and the category check.

![01_Executive](powerbi/screenshots/01_Executive.png)
![02_Operations](powerbi/screenshots/02_Operations.png)
![03_Categories](powerbi/screenshots/03_Categories.png)

## How this was built

| Step | Tool | Output |
| :--- | :--- | :--- |
| Data quality and analysis | Python, pandas | `notebooks/01_analysis.ipynb` |
| Same questions in SQL | DuckDB | `sql/01`–`sql/06` |
| Dashboard | Power BI | `powerbi/ecommerce_operations_dashboard.pbix` |
| Executive workbook | Excel | `excel/ecommerce_operations_summary.xlsx` |

### Method notes worth knowing

* **Grain discipline.** A delivery is an event of the order, not of the product. Seller and category late rates are deduplicated to order-seller and order-category level before averaging; item-level averaging silently overweights multi-item orders.
* **Cross-validation.** Each pandas result was reproduced in SQL. Two grain discrepancies were caught this way and fixed before reporting.
* **Truncated periods.** August 2018 is incomplete in the data (last order Aug 29) and November 2016 has no delivered orders; both are excluded from month-to-month comparisons and the reason is stated, not hidden.
* **Delivered orders only** for revenue and late-rate analysis (96,478 of 99,441 orders).

## Data source

[Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle, ~100k anonymized real orders from 2016–2018, licensed CC BY-NC-SA 4.0. Raw CSVs are not included in this repository; download them from Kaggle and place them in `data/raw/` to reproduce the analysis.

## Repository structure

```text
ecommerce-operations-intelligence/
├── README.md
├── data/
│   ├── raw/          # Olist CSVs (not tracked; download from Kaggle)
│   └── processed/    # aggregated tables feeding Power BI and Excel
├── notebooks/
│   └── 01_analysis.ipynb
├── sql/              # 01 monthly revenue ... 06 category late rates
├── powerbi/
│   ├── ecommerce_operations_dashboard.pbix
│   └── screenshots/
├── excel/
│   └── ecommerce_operations_summary.xlsx
└── reports/
