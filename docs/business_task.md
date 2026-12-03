# Olist E-Commerce Analytics

**End-to-End Data Analytics Portfolio Project**

## 1. Project Overview

This project focuses on analyzing the Brazilian e-commerce marketplace Olist using its historical transactional dataset.

Olist is a Brazilian e-commerce platform that connects multiple sellers with customers across Brazil. The dataset contains information about orders, customers, products, sellers, payments, deliveries, and customer reviews.

The project applies an end-to-end data analytics approach using PostgreSQL, Python, Pandas, and Power BI to investigate marketplace performance, identify business patterns, evaluate operational efficiency, and generate actionable insights.

The analysis covers sales performance, product assortment, customer behavior, delivery operations, and customer satisfaction.

## 2. Business Context

An e-commerce marketplace operates through interactions between customers, sellers, products, orders, payment processes, and delivery services.

Understanding these interactions is essential for evaluating the overall performance of the platform.

Historical transaction data can reveal important patterns, such as:
- Changes in sales performance and order volume over time.
- Differences in revenue contribution across product categories.
- Customer purchasing patterns and repeat purchase behavior.
- Geographical differences in marketplace activity.
- Delivery performance and the frequency of late or unsuccessful deliveries.
- Relationships between delivery experience and customer satisfaction.

By analyzing these aspects together, it is possible to develop a more comprehensive understanding of marketplace operations and identify areas that may require further investigation or improvement.

## 3. Business Problem

The main business problem addressed by this project is the lack of a consolidated analytical view of marketplace performance across sales, products, customers, and delivery operations.

Although transactional data contains information about different aspects of the business, these data sources need to be integrated, validated, and analyzed to extract meaningful insights.

The project aims to transform raw marketplace data into structured business metrics, analytical findings, and interactive visualizations that can support data-driven decision-making.

## 4. Project Objectives

The primary objectives are:

1. Evaluate overall marketplace performance using key business metrics.
2. Analyze sales dynamics and identify trends and seasonal patterns.
3. Evaluate product categories based on their contribution to marketplace revenue and sales stability.
4. Investigate customer purchasing behavior, including repeat purchases and retention.
5. Analyze the geographical distribution of customers and marketplace activity.
6. Evaluate delivery efficiency and identify potential operational problems.
7. Investigate customer satisfaction and its relationship with delivery performance.
8. Identify significant patterns, anomalies, and potential areas for business improvement.
9. Present the results through an interactive Power BI dashboard.

## 5. Key Business Questions

### 5.1. Sales Performance

- How do order volumes and GMV change over time?
- Are there identifiable seasonal patterns in marketplace activity?
- How does the average order value (AOV) change over time?
- What proportion of orders are cancelled?
- How much do customers pay for delivery on average?
- Are there periods of significant growth or decline in marketplace activity?

### 5.2. Products and Assortment

- Which product categories generate the highest revenue?
- Which categories contribute most to total sales?
- How does average order value differ across product categories?
- Which categories demonstrate stable or volatile sales?
- How can products and categories be segmented using ABC and XYZ analysis?
- Which categories represent the largest contribution to marketplace revenue?

### 5.3. Customer Behavior

- How many unique customers use the marketplace?
- What proportion of customers make repeat purchases?
- How many orders does an average customer place?
- How does customer retention change over time?
- How do customer cohorts behave after their first purchase?
- How are customers distributed geographically?
- Are there identifiable differences in purchasing behavior across customer groups or regions?

### 5.4. Delivery Performance and Customer Satisfaction

- How long does it take to deliver an order?
- How often are orders delivered later than the estimated delivery date?
- How does actual delivery time compare with estimated delivery time?
- What proportion of orders are cancelled or not successfully delivered?
- How are customer review scores distributed?
- Is there an association between delivery delays and lower customer review scores?
- How does delivery performance differ across sellers and geographical regions?
- Which sellers or regions demonstrate comparatively poor delivery performance?

## 6. Key Business Metrics

The project will define and calculate a set of core business metrics.

| Area | Metric | Description |
|---|---|---|
| Sales | Total Orders | Number of distinct orders |
| Sales | GMV | Total value of purchased products |
| Sales | AOV | Average GMV per order |
| Customers | Unique Customers | Number of distinct customers |
| Customers | Repeat Purchase Rate | Share of customers who placed more than one order |
| Customers | Orders per Customer | Average number of orders per customer |
| Customers | Retention Rate | Share of customers returning in subsequent periods |
| Products | Category Revenue | Revenue generated by each product category |
| Delivery | Average Delivery Time | Average time between purchase and customer delivery |
| Delivery | Late Delivery Rate | Share of delivered orders received after the estimated date |
| Delivery | Average Freight Cost | Average delivery cost per relevant observation |
| Customer Experience | Average Review Score | Average customer review score |
| Customer Experience | Review Score Distribution | Distribution of customer ratings |

All metrics will have explicitly documented calculation rules, including the relevant observation level, filters, and treatment of cancelled or undelivered orders.

## 7. Data and Methodology

### 7.1. Data Source

The project uses the Brazilian E-Commerce Public Dataset by Olist, publicly available on Kaggle.

The dataset contains nine CSV files covering different aspects of marketplace operations:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

The data will be imported into PostgreSQL for initial inspection, validation, preparation, and SQL-based analysis.

### 7.2. Data Quality Assessment

Before conducting the analysis, the dataset will be examined to identify potential quality issues.

The assessment includes:
- Verifying table structures and data types.
- Identifying missing values.
- Checking duplicate records.
- Examining primary and foreign key relationships.
- Verifying data consistency and referential integrity.
- Checking the validity of dates, prices, payment values, and order statuses.
- Identifying limitations that may affect analytical results.

### 7.3. Data Analysis

The project combines SQL-based analysis and Python-based exploratory analysis.

**PostgreSQL** will be used for:
- Data inspection and preparation.
- Joining related datasets.
- Calculating business metrics.
- Aggregating and segmenting data.
- Cohort and retention analysis.
- Preparing analytical datasets.

**Python and Pandas** will be used for:
- Exploratory Data Analysis (EDA).
- Statistical analysis.
- Distribution analysis and outlier investigation.
- ABC and XYZ analysis.
- Data visualization.
- Formulating and testing statistical hypotheses.

### 7.4. Statistical Analysis

Statistical methods will be applied where appropriate to investigate patterns and evaluate analytical hypotheses.

The analysis may include:
- Descriptive statistics.
- Distribution analysis.
- Measures of variability.
- Confidence intervals.
- Statistical hypothesis testing.
- Investigation of relationships between business variables.

Statistical conclusions will account for the limitations of the available data. Correlation will not be interpreted as evidence of causation.

## 8. Dashboard and Reporting

The final analytical results will be presented in an interactive Power BI dashboard consisting of three main sections.

### Page 1. Business Overview

Provides a high-level overview of marketplace performance.

Includes:
- Core business KPIs.
- Sales and order dynamics.
- GMV and AOV trends.
- Geographical distribution of sales.
- Interactive filters.

### Page 2. Products and Customers

Focuses on product assortment and customer behavior.

Includes:
- Product category performance.
- ABC/XYZ analysis.
- Customer purchasing metrics.
- Repeat purchase indicators.
- Cohort analysis and customer retention.

### Page 3. Delivery and Customer Experience

Focuses on operational efficiency and customer satisfaction.

Includes:
- Delivery time analysis.
- Late delivery rate.
- Actual versus estimated delivery performance.
- Customer review scores.
- Seller and regional comparisons.

The dashboard will include interactive filters and visual interactions to help users investigate marketplace performance from different perspectives.

## 9. Expected Deliverables

The project is expected to produce:

1. A structured PostgreSQL database with validated source data.
2. SQL scripts documenting data inspection, preparation, and business metric calculations.
3. An exploratory Python notebook with statistical analysis and visualizations.
4. An analysis of sales, product assortment, customers, and delivery operations.
5. An interactive three-page Power BI dashboard.
6. An Entity Relationship Diagram (ERD) describing the database structure.
7. Documentation of metric definitions and analytical methodology.
8. A set of evidence-based business insights and potential recommendations.
9. A GitHub repository with project documentation and reproducible analytical code.
10. A concise presentation of the project's findings.

## 10. Limitations

The analysis is based on historical data from a specific marketplace and period. Therefore, findings should be interpreted within the context of the available dataset.

Potential limitations include:
- The dataset does not necessarily represent the current state of the Olist marketplace.
- Historical observations cannot automatically be generalized to future business performance.
- Missing values and data quality issues may affect certain calculations.
- The dataset may not contain all business factors influencing customer behavior, sales, or delivery performance.
- Observational data alone cannot establish causal relationships.

All relevant limitations and assumptions will be documented during the analysis.

## 11. Final Goal

The ultimate goal of this project is to demonstrate the ability to independently perform an end-to-end data analytics workflow: from understanding a business problem and preparing raw data to conducting analytical investigations, interpreting results, and presenting findings through an interactive business dashboard.

The project emphasizes analytical reasoning, data quality, correct metric calculation, business-oriented interpretation, and the ability to translate data into meaningful insights.