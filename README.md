# E-Commerce Transactions Analysis

An interactive Power BI dashboard that analyses e-commerce sales performance across products, categories, regions and time, built on data prepared with SQL.

## Overview
This project combines customer, product and transaction data into a single dashboard showing revenue, order volume, customer activity and average order value (AOV). It helps stakeholders quickly spot best-selling products, track monthly sales trends, compare regions and find opportunities to grow the business.

Read the full [case study](docs/E-Commerce%20case%20study.pdf).

## Business Objectives
- Track overall sales performance using total revenue, total orders, active customers and AOV
- Identify the products and categories that generate most of the revenue
- Analyse monthly revenue trends to spot seasonality or growth
- Compare sales performance and customer distribution across regions
- Support data-driven decisions on inventory, marketing, pricing and regional expansion

## Dataset
Data comes from three Excel files:

| File | Contents |
|---|---|
| `Customers.xlsx` | Customer records |
| `Products.xlsx` | Product records |
| `Transactions.xlsx` | Order and transaction records |

## Tools Used
- **Excel / CSV:** source data files
- **SQL:** data extraction, cleaning, transformation and aggregation across the three related tables
- **Power BI:** interactive dashboard with KPI cards, bar charts, line charts, donut charts and summary tables

## Methodology
1. **Data collection:** gathered raw data from Customers, Products and Transactions
2. **Data cleaning and transformation:** cleaned the data with SQL, resolved inconsistencies and set up relationships between tables
3. **Data modelling:** built a relational model linking transactions to customers and products using primary and foreign keys
4. **Exploratory analysis:** calculated total revenue, total orders, active customers and AOV
5. **Dashboard design:** built KPI cards, bar charts, line charts, donut charts and summary tables in Power BI
6. **Insight generation:** reviewed the visuals and drew business insights and recommendations

## Dashboard Preview
![E-Commerce Revenue Performance Dashboard](images/dashboard.png)

## Key Findings

**Overall performance**
- 1,000 orders
- $689,996 total revenue
- 199 active customers
- $690 average order value

**Monthly trend**
- 2024 revenue was volatile month to month
- Highs in January, July and September
- Lows in months such as November, with a partial recovery in December

**Regional performance**
- **South America:** top region, with the most customers (59), highest revenue ($219,353) and an AOV of $721.55
- **North America and Asia:** similar total revenue of about $152,300 each. North America had fewer customers but a higher AOV ($697.59)
- **Europe:** higher AOV ($710.49) but lower revenue ($166,255) and fewer customers (50), suggesting room to acquire more customers

**Products**
- TechPro Headphones was the top product by revenue ($19,513.80)
- The top 10 products had very close revenues, so income is spread across many products rather than depending on one

## Conclusion and Recommendations
- The business is diversified across products and regions, with strong performance in South America
- Plan targeted campaigns for lower-revenue months such as November
- Europe is a clear opportunity for customer acquisition
- Asia's order values suggest strong monetisation potential
- These insights can guide marketing, inventory, pricing and regional expansion decisions

## Repository Structure
```
├── Dashboard/
│   └── E-Commerce_Revenue_Performance_Dashboard.pbix
├── data/
│   ├── Customers.xlsx
│   ├── Products.xlsx
│   └── Transactions.xlsx
├── docs/
│   └── E-Commerce case study.pdf
├── images/
│   └── dashboard.png
├── sql/
│   └── Ecommerce_sql_Queries.sql
└── README.md
```

## How to View the Dashboard
1. Download the [Power BI file](Dashboard/E-Commerce_Revenue_Performance_Dashboard.pbix)
2. Open it in Power BI Desktop (free from Microsoft)
3. If the data does not refresh, update the data source path to the Excel files in the `data` folder

## Author
Udayasree T
