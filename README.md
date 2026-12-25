# Flipkart E-Commerce Sales & Customer Rating Analysis

An end-to-end data analytics project evaluating **1,000 Flipkart e-commerce orders** (Feb 2024 – Feb 2025) across **Microsoft Excel, MySQL, and Power BI** to track revenue performance, payment preferences, month-over-month growth, and customer rating risk.

![Flipkart Sales Dashboard](images/dashboard_overview.png)images

---

## Executive KPI Summary

| Metric | Value |
| :--- | :--- |
| **Total Revenue** | ₹75.21M (₹7.52 Cr) |
| **Total Orders** | 1,000 |
| **Total Units Sold** | 3,097 |
| **Average Order Value (AOV)** | ₹75.21K |
| **Average Customer Rating** | 3.01 / 5.00 |

---

## Key Business Insights

1. **Customer Experience & Retention Risk:** **46.9% of all orders** (469 orders, generating **₹3.54 Cr** in revenue) fall into the **Low** rating tier, compared to **27.2%** in **High** (272 orders, ₹2.07 Cr) and **25.9%** in **Medium** (259 orders, ₹1.90 Cr). Addressing product quality and fulfillment issues in low-rated orders represents the largest retention opportunity.
2. **Seasonal Peak & Partial-Month Normalization:** Monthly revenue peaked in **July 2024 (`2024-07`) at ₹76.37 Lakhs** across 97 orders (+52.98% MoM rebound following June). Both **February 2024** (47 orders, ₹39.10 Lakhs) and **February 2025** (26 orders, ₹15.06 Lakhs) represent partial-month reporting windows rather than seasonal demand drops.
3. **Payment Method Breakdown:** **UPI** leads order volume at **17.6%** (176 orders), followed closely by **Wallet** (172 orders), **Debit Card** (171 orders), **COD** (169 orders), **Net Banking** (166 orders), and **Credit Card** (146 orders).
4. **Category Revenue Distribution:** **Electronics** leads all five product categories in total revenue (~₹1.73 Cr), followed by **Clothing** (~₹1.5M), **Books** (₹14.79M across 209 orders), **Beauty** (~₹1.5M), and **Home & Kitchen** (~₹1.3M).

---

## Tools & Methodology

* **Microsoft Excel:** Audited raw records, standardized date formats, engineered `order_month` and `rating_tier` fields, and built Pivot Table summaries for baseline KPI validation.
* **MySQL:** Loaded the cleaned dataset into `flipkart_project.flipkart_sales` and authored SQL queries using aggregations, subqueries for percentage shares, **CTEs (`WITH`)**, and **`LAG()` window functions** to compute Month-over-Month (MoM) revenue growth.
* **Power BI:** Built an interactive executive dashboard featuring **5 custom DAX measures** (`Total Revenue`, `Total Orders`, `Total Quantity`, `Avg Order Value`, `Avg Rating`), dynamic single-row tile slicers (`category`, `rating_tier`), and cross-filtered trend and breakdown visuals.

---

## Repository Structure

```text
flipkart-ecommerce-sales-analysis/
├── README.md
├── data/
│   └── flipkart_sales_cleaned.csv
├── sql/
│   └── flipkart_sales_analysis.sql
├── powerbi/
│   ├── flipkart_sales_dashboard.pbix
│   └── flipkart_sales_dashboard.pdf
└── images/
    └── dashboard_overview.png
```

---

## How to Explore This Project

* **View the Dashboard:** Open `powerbi/flipkart_sales_dashboard.pdf` for a static report view, or open `powerbi/flipkart_sales_dashboard.pbix` in **Power BI Desktop** to interact with the category and rating-tier slicers.
* **Review the SQL Queries:** Open `sql/flipkart_sales_analysis.sql` to inspect the KPI validation, MoM growth CTEs, and rating-tier queries.
