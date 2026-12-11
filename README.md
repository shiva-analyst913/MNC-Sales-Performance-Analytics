# MNC-Sales-Performance-Analytics

**End-to-end Data Analytics Capstone Project | Excel • MySQL • Power BI**

Final project completed during the **3D Websoft Foundation** data analytics on-job training (September 2026).

---

## 1. Project Overview

This project simulates a real business analytics assignment for an MNC. Management has transaction, customer and employee data, but needs a single consolidated view of business performance. As the analyst, I cleaned and analyzed the data, answered key business questions with SQL, and built dashboards in **Excel** and **Power BI** for management.

## 2. Business Problem

Identify revenue and profit drivers, underperforming areas, trends over time, customer behavior and workforce risks, and present the findings in a clear, decision-ready format.

## 3. Objectives

- Analyze total revenue, profit and profit margin
- Measure monthly sales trends
- Compare performance across North, South, East and West regions
- Analyze category and subcategory contribution to revenue and profit
- Evaluate order status (delivered, returned, cancelled)
- Study customer segments, acquisition channels and churn
- Analyze employee training, performance and attrition by department
- Build executive dashboards in Excel and Power BI
- Prepare SQL analysis suitable for technical interviews

## 4. Tools Used

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, Pivot Tables, Pivot Charts, Slicers, KPI dashboard |
| MySQL (Workbench) | Data analysis queries, joins, subqueries, window functions |
| Power BI | Interactive 2-page dashboard with slicers and DAX measures |

## 5. Dataset

| Table | Description |
|---|---|
| `Fact_Orders` | Transaction-level sales data (order, region, category, subcategory, quantity, revenue, cost, profit, order status) |
| `Dim_Customers` | Customer type, acquisition channel, churn flag |
| `Dim_Employees` | Department, salary, training hours, performance rating, attrition |
| `Excel_Practice` | Formula practice | Revenue, profit, margin, revenue bands |
| `KPI_Summary` | Management KPIs | Orders, revenue, cost, profit, AOV, margin, returns |
| `Monthly_Analysis` | Time-series analysis | Month, revenue, profit, orders, quantity, margin |
| `Region_Analysis` | Regional analysis | Region, revenue, profit, orders, margin |
| `Product_Analysis` | Product analysis | Category, subcategory, revenue, profit, quantity |
## 6. Key KPIs

| KPI | Value |
|---|---|
| Total Revenue | 102.36M |
| Total Profit | 30.52M |
| Total Orders | 1,200 |
| Profit Margin | 29.79% |
| Average Order Value | 85.30K |
| Units Sold | 4,835 |

## 7. Dashboards

### Power BI: `Mnc_Sales_Dashboard.pbix`

**Page 1: Executive Sales Overview**
- KPI cards: Revenue, Profit, Orders, Profit Margin %, Avg Order Value
- Monthly Sales Trend, Region-wise Revenue, Category Performance, Order Status
- Slicers: Region, Category, Segment
<img width="1727" height="743" alt="Screenshot (237)" src="https://github.com/user-attachments/assets/e684d025-c0f4-422c-ae5f-3eaae06a07d8" />

**Page 2: Product, Customer & HR Analytics**
- Subcategory Revenue, Profit and Margin by Subcategory
- Customer Type, Acquisition Channel, Churn Flag
- Department-wise Employees and Attrition, Training Hours vs Performance Rating
- Slicers: Customer Type, Department, Sub Category, Acquisition Channel
<img width="1719" height="744" alt="Screenshot (238)" src="https://github.com/user-attachments/assets/b3b9d6aa-5232-4ea0-8085-a330e6f89e5f" />

### Excel: Sales Performance Dashboard
- KPI tiles: Total Orders, Total Revenue, Total Profit, Units Sold, Average Order Value
- Monthly Revenue Trend, Region-wise Sales, Product Performance, Segment-wise Revenue
- Interactive slicers: Segment, Category, Region
<img width="997" height="572" alt="Screenshot (239)" src="https://github.com/user-attachments/assets/559480b4-ccc9-424d-b048-745334afc9f1" />

> 📸 Add screenshots here:
> `![Power BI - Executive Sales Overview](images/powerbi_page1.png)`
> `![Power BI - Customer Overview](images/powerbi_page2.png)`
> `![Excel Dashboard](images/excel_dashboard.png)`

## 8. SQL Analysis

All queries are in [`sql/mnc_analysis.sql`](sql/mnc_analysis.sql). Topics covered:

- Finding duplicate customer records (`GROUP BY` + `HAVING`)
- Employees earning above their department average (correlated subquery)
- Second highest salary (subquery)
- Revenue and profit by region (aggregation)
- Subcategories with revenue above average (`HAVING` + subquery)
- Ranking salespeople by revenue (`RANK() OVER`)
- KPI query: total orders, revenue, profit, profit margin, average order value
<img width="1577" height="984" alt="Screenshot (240)" src="https://github.com/user-attachments/assets/d77cd980-1d4a-43b3-9ee8-6473f6258e4a" />
<img width="1772" height="978" alt="Screenshot (241)" src="https://github.com/user-attachments/assets/238e3abf-0ac6-479f-bf0b-4ca895a7bb22" />

## 9. Key Insights

- The business generated **102.36M in revenue** and **30.52M in profit** across **1,200 orders**, at a profit margin of about **29.8%**.
- Of the 1,200 orders, **712 were delivered**, **247 returned** and **241 cancelled**, so returns and cancellations together are a major area for improvement.
- Out of 300 customers, **56 are flagged as churned** (about 19%).
- Technology is the leading category in revenue and profit.

## 10. Business Recommendations

- Reduce returns and cancellations through better quality checks and delivery tracking
- Focus marketing spend on the best-performing acquisition channels
- Run retention campaigns for customer segments with high churn
- Review departments with high attrition and low training hours

## 11. Project report
- A detailed project report on Mnc Sales & Performance Analytics
[MNC Sales & Performance Analytics - Project Report.pdf](https://github.com/user-attachments/files/36219536/MNC.Sales.Performance.Analytics.-.Project.Report.pdf)

## 12. Skills Demonstrated

Data cleaning • Pivot Tables • Excel dashboards • SQL joins, subqueries, window functions • DAX measures • Power BI visualization • KPI reporting • Business storytelling
