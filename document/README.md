# Marketing Campaign Analysis

## Project Overview

This project analyses customer demographics, purchasing behaviour, product spending patterns, shopping channels, and marketing campaign performance.

The goal is to transform raw customer data into meaningful business insights using MySQL and Power BI, helping businesses understand their customers and evaluate the effectiveness of their marketing campaigns.

## Project Objectives

- Analyse customer demographics and income segments.
- Identify product spending patterns.
- Evaluate marketing campaign acceptance rates.
- Compare website, catalogue, and physical store purchases.
- Develop an interactive Power BI dashboard to communicate findings.

## Tools & Technologies

- **MySQL:** Data exploration, cleaning, analysis, aggregation, and creation of SQL views.
- **Power BI:** Interactive dashboard development and data visualisation.
- **DAX:** Measures and calculations for dashboard KPIs.
- **Microsoft Excel:** Dataset inspection and preparation.

## Dataset

The project uses a marketing campaign dataset containing customer demographic information, income, product spending, purchasing behaviour, and responses to previous marketing campaigns.

The dataset includes customer information such as:

- Customer ID, education, and marital status.
- Income and household composition.
- Spending across different product categories.
- Purchases through website, catalogue, and physical stores.
- Responses to previous marketing campaigns.


## SQL Analysis

MySQL was used to explore and analyse the marketing campaign dataset.

The analysis covered:

- Customer demographics and income segmentation.
- Product spending patterns across different categories.
- Customer purchasing behaviour.
- Marketing campaign acceptance rates.
- Shopping channel performance.
- Identification of high-spending customers.

SQL views were created to organise the analysed data and make it easier to connect to Power BI.

## Power BI Dashboard

An interactive three-page Power BI dashboard was developed to present the analysis and communicate key business insights.

### 1. Marketing Overview
Provides a high-level overview of customer demographics, income, spending patterns, campaign acceptance, and shopping channel performance.

### 2. Customer Insights
Explores customer behaviour through education, marital status, income groups, and the relationship between customer income and total spending.

### 3. Campaign Performance
Evaluates marketing campaign acceptance rates, compares campaign performance, and presents key campaign metrics.

The dashboard includes KPI cards, interactive charts, slicers, and page navigation.

## Dashboard Preview

## Dashboard Preview

### Marketing Overview
![Marketing Overview](images/market_analysis.png)

### Customer Insights
![Customer Insights](images/customer_insight.png)

### Campaign Performance
![Campaign Performance](images/campaign_performance.png)

## Key Business Insights

The analysis provides insights into:

- Customer spending patterns across different product categories.
- Differences in purchasing behaviour across customer income and education groups.
- Performance comparisons between website, catalogue, and physical store purchases.
- Acceptance rates across marketing campaigns.
- Customer responses to the latest marketing campaign.

The findings can help businesses better understand customer behaviour and improve future marketing strategies.

## Project Structure

```text
Marketing-Campaign-Analysis/
│
├── dashboard/
│   └── Marketing_Campaign_Analysis.pbix
│
├── images/
│   ├── marketing_overview.png
│   ├── customer_insights.png
│   └── campaign_performance.png
│
├── sql/
│   └── marketing_campaign_analysis.sql
│
└── documentation/
    └── README.md
```