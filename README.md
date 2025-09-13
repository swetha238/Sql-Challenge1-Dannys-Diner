# Danny's Diner Case Study 🍜

## Overview
This repository contains my analysis of Danny's Diner case study, demonstrating SQL skills in data analysis and business intelligence. The case study involves analyzing customer behavior, sales patterns, and loyalty program effectiveness for a fictional restaurant.

## 📊 Business Context
Danny's Diner is a small restaurant that sells 3 main foods: sushi, curry, and ramen. Danny wants to use the data to answer a few simple questions about his customers, especially about their visiting patterns, how much money they've spent, and which menu items are their favorite.

## 🗄️ Database Schema
The database contains three key tables:

### `sales` table
- `customer_id`: Customer identifier
- `order_date`: Date of the order
- `product_id`: Product identifier

### `menu` table
- `product_id`: Product identifier
- `product_name`: Name of the product (sushi, curry, ramen)
- `price`: Price of the product

### `members` table
- `customer_id`: Customer identifier
- `join_date`: Date when customer joined the loyalty program

## 📁 Repository Structure
```
├── README.md                 # This file
├── sql/                     # SQL queries directory
│   ├── 01_customer_spending.sql
│   ├── 02_visit_frequency.sql
│   ├── 03_first_purchase.sql
│   ├── 04_most_purchased_item.sql
│   ├── 05_most_popular_per_customer.sql
│   ├── 06_first_purchase_after_membership.sql
│   ├── 07_last_purchase_before_membership.sql
│   ├── 08_pre_membership_summary.sql
│   ├── 09_points_calculation.sql
│   └── 10_january_points_calculation.sql
├── data/                    # Sample data files
│   ├── sales.csv
│   ├── menu.csv
│   └── members.csv
└── results/                 # Analysis results and insights
    └── insights.md
```

## 🎯 Case Study Questions & Solutions

### 1. Customer Spending Analysis
**Question**: What is the total amount each customer spent at the restaurant?
- **File**: `sql/01_customer_spending.sql`
- **Implementation**: I used the SUM() function to aggregate the total amount spent by each customer. To join the sales data with menu prices, I implemented an INNER JOIN between the sales and menu tables on product_id. The GROUP BY clause segments the results by customer_id, allowing me to calculate individual spending totals. Finally, I used ORDER BY to sort the results for better readability.

### 2. Visit Frequency Analysis
**Question**: How many days has each customer visited the restaurant?
- **File**: `sql/02_visit_frequency.sql`
- **Implementation**: I utilized the COUNT() function with DISTINCT to count unique visit days per customer. The DISTINCT keyword ensures that multiple orders on the same day are counted as a single visit. The GROUP BY clause groups the results by customer_id, and ORDER BY provides a sorted output for analysis.

### 3. First Purchase Analysis
**Question**: What was the first item from the menu purchased by each customer?
- **File**: `sql/03_first_purchase.sql`
- **Implementation**: I implemented a Common Table Expression (CTE) to handle the complex ranking logic. Within the CTE, I used the DENSE_RANK() window function partitioned by customer_id and ordered by order_date to rank purchases chronologically. The INNER JOIN connects sales data with menu information. The final query filters for rank = 1 to get the first purchase, and GROUP BY ensures unique results per customer.

### 4. Most Popular Item
**Question**: What is the most purchased item on the menu and how many times was it purchased?
- **File**: `sql/04_most_purchased_item.sql`
- **Implementation**: I used COUNT() to tally the number of times each product was purchased. The INNER JOIN connects sales data with menu details to get product names. GROUP BY groups the results by product_id and product_name. ORDER BY with DESC sorts the results in descending order of purchase count, and LIMIT 1 retrieves only the top result.
- **Key Insight**: Ramen is the most popular item with 8 total purchases

### 5. Customer Preferences
**Question**: Which item was the most popular for each customer?
- **File**: `sql/05_most_popular_per_customer.sql`
- **Implementation**: I created a CTE to calculate purchase counts per customer and product. Within the CTE, I used COUNT(*) to count orders and DENSE_RANK() window function partitioned by customer_id and ordered by count in descending order. This ranks each product's popularity within each customer's purchase history. The final query filters for rank = 1 to get the most popular item per customer.
- **Key Insight**: Each customer has different preferences - A prefers ramen, B prefers curry, C prefers ramen

### 6. Post-Membership Behavior
**Question**: Which item was purchased first by the customer after they became a member?
- **File**: `sql/06_first_purchase_after_membership.sql`
- **Implementation**: I used a CTE to filter sales data for post-membership purchases. The INNER JOIN between sales and members tables connects customer data with membership information. The WHERE clause filters for orders after the join_date. DENSE_RANK() window function ranks purchases chronologically within each customer's post-membership period. The final query joins with the menu table to get product names and filters for the first purchase (rank = 1).

### 7. Pre-Membership Behavior
**Question**: Which item was purchased just before the customer became a member?
- **File**: `sql/07_last_purchase_before_membership.sql`
- **Implementation**: Similar to the previous query, I used a CTE to filter pre-membership purchases. The key difference is the WHERE clause filters for orders before the join_date, and the DENSE_RANK() function orders by order_date in descending order (DESC) to rank the most recent pre-membership purchase first. This allows me to identify the last purchase before membership.

### 8. Pre-Membership Summary
**Question**: What is the total items and amount spent for each member before they became a member?
- **File**: `sql/08_pre_membership_summary.sql`
- **Implementation**: I used a CTE to filter pre-membership sales data by joining sales and members tables and filtering for orders before join_date. The main query uses COUNT(*) to count total items and SUM() to calculate total amount spent. The INNER JOIN with the menu table provides price information. GROUP BY segments the results by customer_id for individual summaries.

### 9. Points System Analysis
**Question**: If each $1 spent equates to 10 points and sushi has a 2x points multiplier, how many points would each customer have?
- **File**: `sql/09_points_calculation.sql`
- **Implementation**: I implemented conditional logic using CASE statements to apply different point multipliers based on product type. For sushi, I applied a 2x multiplier (price * 20), while other products use the standard rate (price * 10). The SUM() function aggregates total points per customer, and GROUP BY segments results by customer_id.
- **Key Insight**: Customer A has 860 points, Customer B has 940 points, Customer C has 360 points

### 10. January Points Calculation
**Question**: In the first week after joining, customers earn 2x points on all items. How many points do customers A and B have at the end of January?
- **File**: `sql/10_january_points_calculation.sql`
- **Implementation**: This complex query uses a CTE to calculate date ranges and apply multiple point multipliers. I used DATE_TRUNC() and INTERVAL functions to determine the end of January. The CASE statement implements three conditions: 2x points for sushi (price * 20), 2x points for all items in the first week after joining (price * 20), and standard points for other purchases (price * 10). Multiple INNER JOINs connect sales, members, and menu data with date filtering.
- **Key Insight**: Customer A has 1,370 points, Customer B has 820 points

## 🛠️ Technical Skills Demonstrated
- **SQL Joins**: INNER JOIN, LEFT JOIN
- **Window Functions**: DENSE_RANK(), ROW_NUMBER()
- **Common Table Expressions (CTEs)**: Complex query organization
- **Aggregate Functions**: SUM(), COUNT(), GROUP BY
- **Conditional Logic**: CASE statements
- **Date Functions**: Date arithmetic and comparisons
- **Data Analysis**: Customer segmentation and behavior analysis

## 🚀 How to Run
1. Set up your SQL environment (PostgreSQL, MySQL, SQLite, etc.)
2. Create the database tables using the schema provided
3. Load the sample data from the `data/` directory
4. Execute the SQL queries in the `sql/` directory in order
5. Review the results and insights in the `results/` directory

## 📈 Key Business Insights
- **Customer Loyalty**: Members tend to spend more and visit more frequently
- **Product Performance**: Ramen is the most popular item overall
- **Membership Impact**: The loyalty program shows positive engagement
- **Points Strategy**: The 2x points multiplier for sushi and first-week bonuses are effective

## 🎓 Learning Outcomes
This case study demonstrates proficiency in:
- Complex SQL query writing
- Business intelligence and data analysis
- Customer behavior analysis
- Loyalty program effectiveness measurement
- Data-driven decision making

---

*This case study is part of my portfolio showcasing SQL and data analysis skills for potential employers and interview processes.*