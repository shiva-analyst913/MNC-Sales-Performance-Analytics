create database mnc_sales_project;

use mnc_sales_project;

CREATE TABLE Fact_Orders (Order_ID VARCHAR(50),
Order_Date DATE,
Region VARCHAR(50),
City VARCHAR(100),
Segment VARCHAR(50),
Category VARCHAR(100),
Subcategory VARCHAR(100),
Salesperson VARCHAR(100),
Channel VARCHAR(50),
Payment_Method VARCHAR(50),
Order_Status VARCHAR(50),
Quantity INT,
Unit_Price DECIMAL(12,2),
Discount DECIMAL(5,2),
Revenue DECIMAL(14,2),
Cost DECIMAL(14,2),
Profit DECIMAL(14,2),
Profit_Margin DECIMAL(8,4),
Month VARCHAR(20),
Month_No INT);


create table Dim_Customers (Customer_ID VARCHAR(50),
Customer_Name VARCHAR(150),
Customer_Type VARCHAR(50),
Region VARCHAR(50),
Acquisition_Channel VARCHAR(100),
Signup_Date DATE,
Satisfaction_Score INT,
Churn_Flag INT);


create table Dim_Employees (Employee_ID VARCHAR(50),
Employee_Name VARCHAR(150),
Department VARCHAR(100),
Location VARCHAR(100),
Experience_Years DECIMAL(5,2),
Salary DECIMAL(12,2),
Performance_Rating DECIMAL(5,2),
Training_Hours INT,
Attrition VARCHAR(20));

set global local_infile =1;

LOAD DATA LOCAL INFILE 'C:/Users/SHIVA/Downloads/Fact_Orders.csv'
INTO TABLE Fact_Orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from Fact_Orders;


LOAD DATA LOCAL INFILE 'C:/Users/SHIVA/Downloads/Dim_Customers.csv'
INTO TABLE Dim_Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from Dim_Customers;

LOAD DATA LOCAL INFILE 'C:/Users/SHIVA/Downloads/Dim_Employees.csv'
INTO TABLE Dim_Employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from Dim_Employees;

describe fact_orders;

describe dim_employees;

describe dim_customers;

-- Find the top 5 customers by revenue
## ans: cannot solved because we wont use joins here to get customers data

-- Calculate month-over-month revenue growth using LAG()



-- Find Duplicate customer records
select customer_id, count(*) as records_count from dim_customers
group by customer_id having count(*) > 1;



-- Find Employees earning above their department average
select employee_id, employee_name, department, salary from dim_employees e
where salary > (select avg(salary) from dim_employees where department = e.department);




-- find the second highest salary
select max(salary) as second_salary from dim_employees
where salary < (select max(salary) from dim_employees);

-- Calculate revenue and profit by region
select sum(revenue) as revenue, sum(profit) as profit, region from fact_orders
group by region;

-- Find products with revenue above the overall average
select subcategory, sum(revenue) as total_revenue from fact_orders group by subcategory
having sum(revenue) > (select avg(revenue) from fact_orders);

-- rank Salespeople by revenue using window function
select salesperson, sum(revenue) as total_revenue, rank() over(order by sum(revenue) desc) as revenue_rank
from fact_orders group by salesperson;


-- KPI Management
select count(order_id) as total_orders, sum(revenue) as total_revenue, sum(profit) as total_profit,
round(sum(profit) / sum(revenue) * 100, 2) as profit_margin, round(sum(revenue) / count(order_id), 2) 
as average_order_value from fact_orders;
















