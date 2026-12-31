# 🛒 Flipkart Data Analytics

## 📌 Project Overview

An end-to-end e-commerce data analytics project focused on analyzing Flipkart product listings, pricing strategies, discount patterns, brand presence and customer ratings using MySQL and Power BI.

The project demonstrates the complete data analytics workflow, from raw data cleaning and exploratory data analysis to interactive dashboard development and business insights.

## 🎯 Project Objectives

- Analyze product distribution across categories.
- Understand product pricing and discount strategies.
- Identify dominant brands and product categories.
- Analyze customer ratings and product price relationships.
- Develop interactive dashboards to support data-driven decision-making.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management and data cleaning |
| SQL | Exploratory data analysis |
| MySQL Workbench | Query development |
| Power BI | Interactive dashboard development |
| DAX | Measures and calculated columns |
| Power Query | Data transformation |
| Microsoft Excel | Dataset verification |
| GitHub | Project documentation and version control |

## 📂 Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | Flipkart E-commerce Products |
| Cleaned records | 19,998 |
| Product categories | 33 |
| Data type | E-commerce product listings |
| Database | flipkart_analysis |
| Cleaned table | flipkart_stagging |

The dataset contains product information, categories, brands, retail prices, discounted prices and customer ratings.

## 🔄 Project Workflow

Raw Dataset → MySQL → Data Cleaning → SQL EDA → Power BI → DAX Calculations → Interactive Dashboards → Business Insights

## 🧹 Data Cleaning

Data preparation was performed using MySQL to improve data quality and ensure consistency before analysis.

The preparation process addressed duplicate records, missing values, data types, product categories and numerical price fields.

## 🔍 Exploratory Data Analysis

Performed 20 SQL-based exploratory analysis exercises to identify meaningful patterns in the dataset.

### SQL Concepts Used

- Aggregate functions
- GROUP BY and HAVING
- CASE WHEN statements
- Subqueries
- Correlated subqueries
- Derived tables
- Window functions
- ROW_NUMBER()
- RANK() and DENSE_RANK()
- LAG()
- Running totals
- Moving averages

### Analysis Performed

- Category-wise product distribution
- Average product prices
- Brand-wise discount analysis
- Product price segmentation
- Category-wise average ratings
- Top three expensive products per category
- Category-wise product price contribution
- Consecutive product price comparison
- Cumulative product value analysis

## 📊 Power BI Dashboards

### Dashboard 1 — Product & Pricing Analysis

Analyzes product availability, pricing patterns and discount distribution.

**Key Performance Indicators:**

- Total Products
- Total Categories
- Average Discounted Price
- Average Retail Price
- Average Discount Percentage

**Visualizations:**

- Product count by category
- Average retail vs discounted price
- Product distribution by price segment
- Average discount by category
- Discount segment distribution
- Interactive category filters

![Product and Pricing Analysis](./dashboard1.png)

### Dashboard 2 — Brand & Customer Rating Analysis

Designed to analyze brand presence, product ratings and the relationship between pricing and customer ratings.

**Analysis areas:**

- Top 10 brands by product count
- Category-wise average product ratings
- Product rating distribution
- Selling price vs customer rating
- Category-wise rating segmentation
- Highly rated and low-rated products
- Product rating coverage and data completeness

![Brand and Customer Rating Analysis](./dashboard2.png)

## 📈 Key Business Insights

- The cleaned dataset contains 19,998 product listings across 33 categories.
- The average listed discounted price is approximately ₹1,970.
- The average retail price is approximately ₹2,980.
- The average product discount is approximately 41%.
- Clothing represents the largest product category by listing count.
- Budget and mid-range products dominate the product catalogue.
- Discount levels vary significantly across product categories.
- The average product rating is 3.81 out of 5.
- The dataset contains 3,371 distinct brand values.
- 1,123 products have ratings of 4 or above.
- 342 products have ratings below 3.
- Approximately 90.75% of product listings lack valid
  ratings, limiting customer satisfaction analysis.

## 💡 Business Recommendations

- Prioritize assortment analysis within categories containing the highest number of product listings.
- Evaluate competitive pricing strategies across different product segments.
- Review heavily discounted categories to understand pricing patterns.
- Use customer ratings alongside product prices to identify potential value-for-money products.
- Investigate categories with relatively low customer ratings.

## 📁 Repository Structure

```text
Flipkart-Data-Analytics/
├── Dataset/
│   ├── flipkart_raw.csv
│   └── flipkart_cleaned.csv
├── SQL/
│   ├── Data_Cleaning.sql
│   └── EDA.sql
├── PowerBI/
│   └── Flipkart_Analytics.pbix
├── Screenshots/
│   ├── Product_Pricing.png
│   └── Brand_Rating.png
└── README.md
```

## 🚀 Skills Demonstrated

- Data Cleaning and Transformation
- SQL Query Development
- Exploratory Data Analysis
- Database Connectivity
- DAX Calculations
- Data Visualization
- Dashboard Development
- Business Analysis
- Analytical Problem Solving

## 📝 Conclusion

This project demonstrates how raw e-commerce product data can be transformed into meaningful business insights using SQL and Power BI. The analysis provides a structured understanding of product distribution, pricing, discounts and customer ratings.

The dataset represents product listings rather than actual sales transactions. Therefore, the analysis does not claim to measure revenue, profit or sales volume.

## 👨‍💻 Author

**Vimal Raj**

B.E. Electrical and Electronics Engineering

Aspiring Data Analyst

---

⭐ If you find this project useful, consider starring the repository.
