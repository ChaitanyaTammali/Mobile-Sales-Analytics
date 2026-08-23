# 📱 Mobile Sales Analytics Dashboard

An end-to-end **Mobile Sales Analytics** project built using **SQL Server, Python (Pandas), and Power BI** to analyze mobile sales, product performance, customer behavior, revenue trends, and payment preferences.

---

## 📌 Project Overview

This project analyzes approximately **3,835 mobile sales transactions** across multiple brands, mobile models, cities, customers, and payment methods.

The project follows a complete data analytics workflow:

**Raw Data → SQL Server → Python EDA → Power BI Dashboard → Business Insights**

The goal is to transform raw sales data into meaningful insights that can support business decision-making.

---

## 🎯 Business Objectives

The main objectives of this project are:

- Analyze overall mobile sales performance
- Identify top-performing mobile brands
- Identify top-selling mobile models
- Analyze monthly revenue trends
- Compare revenue across cities
- Understand customer age groups
- Analyze customer rating patterns
- Analyze payment-method preferences
- Identify top customers by revenue
- Build an interactive Power BI dashboard
- Generate actionable business insights

---

# 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **SQL Server** | Data storage, cleaning and analysis |
| **Python** | Exploratory Data Analysis |
| **Pandas** | Data manipulation and analysis |
| **Matplotlib** | Data visualization |
| **Jupyter Notebook** | Python analysis |
| **Power BI** | Interactive dashboard |
| **DAX** | Measures and calculations |
| **Excel** | Initial data preparation |

---

# 🔄 Project Workflow

```text
                 Raw Mobile Sales Data
                          │
                          ▼
                 Excel Data Preparation
                          │
                          ▼
                     SQL Server
              Cleaning & Data Analysis
                          │
                          ▼
                   Python / Pandas
              Exploratory Data Analysis
                          │
                          ▼
                      Power BI
                Interactive Dashboard
                          │
                          ▼
                   Business Insights
```

---

# 📊 Dataset

The dataset contains approximately **3,835 transactions**.

### Main columns

- Transaction ID
- Customer Name
- Customer Age
- Brand
- Mobile Model
- Units Sold
- Price Per Unit
- City
- Payment Method
- Customer Rating
- Day
- Month
- Year
- Day Name

A Revenue field was created using:

```text
Revenue = Units Sold × Price Per Unit
```

Customer age groups were created as:

```text
18–24
25–34
35–44
45–54
55+
```

---

# 🧹 Data Preparation

The following data preparation steps were performed:

- Combined the required Excel sheets
- Removed duplicate Transaction ID columns
- Checked column names and data types
- Checked missing values
- Checked duplicate records
- Standardized categorical values
- Converted `Price_Per_Unit` to decimal format
- Checked customer age for potential outliers
- Created Revenue
- Created Customer Age Groups
- Created a sorting field for Age Groups

---

# 🗄️ SQL Analysis

SQL Server was used for data cleaning, transformation and business analysis.

### Analysis performed

- Total revenue
- Total units sold
- Number of transactions
- Average selling price
- Average customer rating
- Revenue by brand
- Revenue by city
- Sales by mobile model
- Top-selling products
- Customer analysis
- Grouping and aggregation
- Filtering and sorting
- CTEs
- Window functions

### Example — Total Revenue

```sql
SELECT
    SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue
FROM MobileSales;
```

### Example — Revenue by Brand

```sql
SELECT
    Brand,
    SUM(Units_Sold * Price_Per_Unit) AS Total_Revenue
FROM MobileSales
GROUP BY Brand
ORDER BY Total_Revenue DESC;
```

---

# 🐍 Python Exploratory Data Analysis

Python and Pandas were used to explore and validate the data before creating the Power BI dashboard.

### Libraries

```python
import pandas as pd
import matplotlib.pyplot as plt
```

### EDA activities

- Loaded data into Pandas
- Inspected dataset structure
- Checked rows and columns
- Checked data types
- Checked missing values
- Checked duplicates
- Generated descriptive statistics
- Checked numerical distributions
- Checked potential outliers
- Created revenue calculations
- Analyzed brands
- Analyzed mobile models
- Analyzed cities
- Analyzed customers

### Revenue calculation

```python
mobilesales["Revenue"] = (
    mobilesales["Units_Sold"] *
    mobilesales["Price_Per_Unit"]
)
```

### Revenue by Mobile Model

```python
mobilesales.groupby(
    "Mobile_Model"
)["Revenue"].sum().sort_values(
    ascending=False
)
```

---

# 📊 Power BI Dashboard

The final Power BI report contains **3 analytical pages**.

---

## 1️⃣ Mobile Sales Dashboard

### Purpose

Provides an executive overview of the overall sales performance.

### KPIs

- 💰 Total Revenue
- 📦 Total Units
- 🧾 Transactions
- ⭐ Average Rating
- 💵 Average Selling Price

### Visualizations

- Monthly Revenue Trend
- Revenue by Brand
- Top 10 Cities by Revenue
- Payment Methods

### Filters

- Brand
- City
- Month
- Year

### 📸 Dashboard Preview

![Mobile Sales Dashboard](Images/mobile-sales-dashboard.png)

---

# 2️⃣ Product Performance

### Purpose

Analyzes brand and mobile-model performance.

### Visualizations

- Revenue by Mobile Model
- Units Sold by Brand
- Average Price by Brand
- Average Rating by Brand
- Top 10 Mobile Models by Units Sold

### Filters

- Month
- Brand

### 📸 Dashboard Preview

![Product Performance](Images/product-performance.png)

---

# 3️⃣ Customer Insights

### Purpose

Analyzes customer demographics, ratings, payment preferences and high-value customers.

### Visualizations

- Customer Age Distribution
- Customer Rating Distribution
- Revenue by Age Group
- Payment Methods
- Top 10 Customers by Revenue

### Filters

- City
- Brand

### Age Groups

```text
18–24
25–34
35–44
45–54
55+
```

### 📸 Dashboard Preview

![Customer Insights](Images/customer-insights.png)

---

# 📈 Key KPIs

| KPI | Approximate Value |
|---|---:|
| Total Revenue | ₹769M |
| Total Units | 19.2K |
| Transactions | 3.8K |
| Average Rating | 3.7 |
| Average Selling Price | ₹40.1K |

> KPI values may change when dashboard filters are applied.

---

# 💡 Business Questions Answered

### Sales Performance

- What is the total revenue?
- How many units were sold?
- How does revenue change month by month?
- Which cities generate the most revenue?

### Product Performance

- Which brands generate the most revenue?
- Which brands sell the most units?
- Which mobile models are the top sellers?
- Which brands have higher average selling prices?
- Which brands have higher average customer ratings?

### Customer Insights

- Which age groups generate the most revenue?
- What is the customer rating distribution?
- Who are the top customers by revenue?
- Which payment methods are most commonly used?

---

# 🎯 Business Recommendations

Based on the dashboard analysis:

- Focus marketing campaigns on high-performing brands and mobile models.
- Review low-performing products for promotional opportunities.
- Target high-revenue customer segments.
- Use city-level performance to optimize regional marketing.
- Monitor customer ratings to improve customer experience.
- Use payment preferences when planning promotions.
- Use monthly revenue trends for inventory and sales planning.

---

# 📁 Repository Structure

```text
Mobile-Sales-Analytics/
│
├── data/
│   └── Mobile Sales Data.xlsx
│
├── sql/
│   └── Mobile_Sales_Analysis.sql
│
├── python/
│   └── Mobile_Sales_Analysis.ipynb
│
├── powerbi/
│   └── Mobile_Sales_Dashboard.pbix
│
├── Images/
│   ├── mobile-sales-dashboard.png
│   ├── product-performance.png
│   └── customer-insights.png
│
└── README.md
```

---

# 🚀 Skills Demonstrated

- SQL
- SQL Server
- Python
- Pandas
- Matplotlib
- Excel
- Power BI
- DAX
- Data Cleaning
- Exploratory Data Analysis
- Data Visualization
- KPI Development
- Dashboard Design
- Business Analysis
- Customer Analysis
- Sales Analysis
- Data Storytelling

---

# 👨‍💻 Author

## Tammali Chaitanya

**Aspiring Data Analyst**

### Skills

`SQL` • `Python` • `Excel` • `Power BI` • `DAX` • `Pandas` • `Data Visualization`

---

# ⭐ Project Summary

This project demonstrates an end-to-end data analytics workflow, transforming raw mobile sales data into actionable business insights using **SQL Server, Python, and Power BI**.

The final dashboard provides an interactive view of:

**Sales Performance → Product Performance → Customer Insights**

This project demonstrates practical skills in data cleaning, SQL analysis, Python EDA, dashboard development, KPI creation and business storytelling.