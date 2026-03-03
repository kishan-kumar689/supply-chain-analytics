# 🚚 Supply Chain Performance & Demand Analytics Dashboard

![Python](https://img.shields.io/badge/Python-3.10-blue?logo=python)
![SQL](https://img.shields.io/badge/SQL-SQLite-orange?logo=sqlite)
![PowerBI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

> **End-to-end data analytics project** — from raw messy data to an executive-level Power BI dashboard — uncovering $3.5M in profit leakage and a critically low 42.7% On-Time Delivery Rate across a global supply chain.

---

## 📌 Problem Statement

A mid-size e-commerce company is facing:
- 🔴 Frequent stockouts and delayed shipments
- 🔴 Rising operational costs with unknown root causes
- 🔴 No visibility into which products, regions, or shipping modes are underperforming

**Goal:** Build a data pipeline to clean, analyze, and visualize 3 years of transactional supply chain data — and deliver actionable insights to business stakeholders.

---

## 🏗️ Project Architecture

```
Raw Data (180K rows)
        ↓
Python (Pandas) → Data Cleaning & Feature Engineering
        ↓
SQL (SQLite) → KPI Queries & Business Logic
        ↓
Power BI → 3-Page Executive Dashboard
```

---

## 📂 Folder Structure

```
supply-chain-analytics/
│
├── data/
│   ├── raw/                        ← Original DataCo dataset
│   └── cleaned/                    ← Cleaned CSVs + KPI exports
│       ├── supply_chain_cleaned.csv
│       ├── otd_by_region.csv
│       ├── monthly_trend.csv
│       ├── shipping_mode.csv
│       ├── loss_products.csv
│       ├── category_profit.csv
│       └── discount_impact.csv
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb      ← Python cleaning & EDA
│   └── 02_sql_analysis.ipynb       ← SQL KPI queries
│
├── sql/
│   └── kpi_queries.sql             ← All 6 KPI queries
│
├── powerbi/
│   └── supply_chain_dashboard.pbix ← Power BI dashboard file
│
└── README.md
```

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| Python (Pandas, NumPy) | Data cleaning, feature engineering |
| SQLite (via Python) | KPI querying & business logic |
| Power BI Desktop | Interactive executive dashboard |
| Jupyter Notebook | Analysis environment |

---

## 📊 Dataset

- **Source:** [DataCo Smart Supply Chain Dataset — Kaggle](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)
- **Size:** 180,519 rows × 53 columns
- **Period:** January 2015 — January 2018
- **Domain:** E-commerce supply chain — orders, shipping, customers, products

---

## 🧹 Phase 1 — Data Cleaning (Python)

### What Was Done

- Removed PII columns (customer email, password)
- Dropped `Order Zipcode` — 86% missing values
- Fixed date columns from string → datetime
- Standardised all text columns (Title Case + strip whitespace)
- Capped order quantity outliers at 99th percentile
- Flagged loss-making orders without removing them

### Feature Engineering (6 New Columns)

| Feature | Description |
|---------|-------------|
| `Delivery_Delay_Days` | Actual days minus scheduled days |
| `Is_Late_Delivery` | Binary flag — 1 if late, 0 if on time |
| `OTD_Flag` | Human-readable — "On Time" or "Late" |
| `Profit_Margin_Pct` | Order profit as % of sales |
| `Is_Loss` | Binary flag — 1 if order profit < 0 |
| `Order_YearMonth` | Period column for time series analysis |

---

## 🗄️ Phase 2 — SQL KPI Analysis

### 6 Business Questions Answered

| Query | Business Question | Key Finding |
|-------|------------------|-------------|
| Q1 | OTD Rate by Region | Central Africa worst at **39.3%** |
| Q2 | Top Loss-Making Products | **$3.5M+** losses in top 10 products |
| Q3 | Monthly Revenue Trend | **60% revenue drop** from Oct 2017 |
| Q4 | Shipping Mode Performance | First Class — **0% OTD Rate!** |
| Q5 | Profit Leakage by Category | Men's Clothing — **24% loss order rate** |
| Q6 | Discount Impact Analysis | Discounts **NOT** the cause of losses |

---

## 📈 Phase 3 — Power BI Dashboard

### 3-Page Executive Dashboard (Dark Navy + Gold Theme)

**Page 1 — Executive Overview**
- KPI Cards: Total Revenue ($33M), Total Orders (180K), OTD Rate (42.7%), Profit Margin (12%)
- Monthly Revenue Trend Line Chart (2015–2018)
- OTD Rate by Shipping Mode Bar Chart

**Page 2 — Logistics & Delivery**
- OTD Rate by all 23 global regions
- Total Orders volume by region
- Shipping Mode performance comparison

**Page 3 — Profitability Analysis**
- Top 10 loss-making products (negative bar chart)
- Profit leakage by product category
- Profit margin across discount bands

---

## 🔍 Key Insights

### 1. Systemic Delivery Failure
> No region achieved even **50% On-Time Delivery Rate** against an 85% industry benchmark. This is a systemic logistics issue, not a regional one.

- 🔴 First Class Shipping — **0% OTD** across 27,814 orders
- 🔴 Standard Class — Best performer at only **60% OTD**
- 🔴 Worst Region: Central Africa at **39.3%**

### 2. $3.5M+ Profit Leakage
> Top 10 loss-making products generated over $3.5M in losses with a consistent **-63% margin** — indicating a structural pricing issue, not random discounting.

- Field & Stream Gun Safe alone: **-$728,571**
- All loss products share similar -60% to -63% margin
- Discounts have no meaningful impact on margins

### 3. Revenue Collapse (Oct 2017)
> Monthly order volume dropped **60%** from 5,000+ to 2,000+ orders in October 2017 — a critical operational event requiring further investigation.

---

## 💡 Business Recommendations

| Priority | Area | Recommendation |
|----------|------|---------------|
| 🔴 Critical | Logistics | Investigate First Class SLA failures immediately |
| 🔴 High | Pricing | Review top 5 loss product pricing — structural issue |
| 🟡 High | Inventory | Consider discontinuing Men's Clothing category |
| 🔵 Medium | Operations | Root cause analysis for Oct 2017 revenue collapse |

---

## 🚀 How to Run This Project

### 1. Clone the Repository
```bash
git clone https://github.com/kishan-kumar689/supply-chain-analytics.git
cd supply-chain-analytics
```

### 2. Install Dependencies
```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### 3. Download Dataset
Download from [Kaggle](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) and place in `data/raw/`

### 4. Run Notebooks in Order
```
notebooks/01_data_cleaning.ipynb
notebooks/02_sql_analysis.ipynb
```

### 5. Open Power BI Dashboard
Open `powerbi/supply_chain_dashboard.pbix` in Power BI Desktop

---

## 👤 Author

**Kishan Kumar**

📧 Connect on [LinkedIn](www.linkedin.com/in/kishan-kumar-63078a228)
⭐ If you found this useful, please star the repository!

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
