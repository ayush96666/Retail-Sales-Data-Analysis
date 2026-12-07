# Retail Sales Performance Analysis & Power BI Dashboard

## Project Overview
An end-to-end Data Analytics project analyzing 1,000 retail transactions to uncover revenue trends, product category performance, and customer demographic patterns. The workflow spans data cleaning and exploratory analysis in **Python**, business querying in **SQL (SQLite)**, and interactive KPI reporting in **Power BI Desktop**.

![Retail Sales Performance Dashboard](dashboard.png)

---

## Tech Stack & Tools
* **Data Cleaning & EDA:** Python (Pandas, NumPy, Matplotlib) in VS Code (`cleaning.ipynb`)
* **Database & Querying:** SQLite (`retail_analysis.sql`)
* **BI & Visualization:** Power BI Desktop & DAX (`retail_sales_dashboard.pbix`)

---

## Data Cleaning & Feature Engineering
* Standardized date formats and extracted `Year` and `Month` fields for time-series trend analysis.
* Verified mathematical integrity across `Quantity`, `Price per Unit`, and `Total Amount` (1,000 valid records, zero missing/corrupt totals).
* Engineered customer demographic cohorts (`Age Group`: `18-25`, `26-35`, `36-50`, `50+`) to segment purchasing behavior.

---

## Key KPIs & Business Insights
* **Overall Performance:** Generated **456,000** in total revenue across **1,000** orders (**2,514** total units sold) with an Average Order Value (AOV) of **456.00**.
* **Category Leadership:** **Electronics** and **Clothing** lead overall revenue generation, closely followed by **Beauty**, showing strong multi-category demand rather than reliance on a single product line.
* **Demographic Purchasing Power:** Customers in the **36–50** and **50+** age groups contribute the largest share of total revenue, outperforming younger cohorts (`18–25` and `26–35`).
* **Balanced Gender Split:** Revenue is evenly distributed across genders—**Female** shoppers generated **233,000** (510 orders) while **Male** shoppers contributed **223,000** (490 orders, 455.43 AOV).
* **Seasonality:** Monthly revenue exhibits clear seasonal peaks in **May** and **October**, with a noticeable dip in **September**.

---

## Business Recommendations
1. **Retention Campaigns for High-Value Cohorts:** Target the `36–50` and `50+` segments with loyalty rewards and bundled offers in Electronics and Clothing to maximize repeat order frequency.
2. **Seasonal Inventory & Promo Planning:** Stock high-demand SKUs ahead of May and October peaks, and introduce mid-quarter flash discounts in September to offset seasonal dips.
3. **Youth Segment Conversion (`18–25`):** Introduce entry-level bundles in the Beauty category to increase AOV among younger buyers.

---

## Repository Structure
* `notebooks/cleaning.ipynb` — Python data cleaning, feature engineering, and initial EDA charts.
* `sql/retail_analysis.sql` — SQL queries for category revenue, monthly trends, and customer segmentation.
* `dashboard/retail_sales_dashboard.pbix` — Interactive Power BI report with custom DAX measures (`Total Revenue`, `Total Orders`, `Average Order Value`) and dynamic slicers.