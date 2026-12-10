#examine the table structure
DESCRIBE marketing_campaign;


# preview the dataset
SELECT *
FROM marketing_campaign
LIMIT 10;


# Count total records
SELECT
    COUNT(*) AS total_records
FROM marketing_campaign;


-- 4. Count unique customers
SELECT
    COUNT(DISTINCT ID) AS total_customers
FROM marketing_campaign;


# Check the customer income range
SELECT
    MIN(Income) AS minimum_income,
    MAX(Income) AS maximum_income,
    ROUND(AVG(Income), 2) AS average_income
FROM marketing_campaign;

# customer demographics
# Customer distribution by education
SELECT
    Education,
    COUNT(*) AS total_customers
FROM marketing_campaign
GROUP BY Education
ORDER BY total_customers DESC;


# Customer distribution by marital status
SELECT
    Marital_Status,
    COUNT(*) AS total_customers
FROM marketing_campaign
GROUP BY Marital_Status
ORDER BY total_customers DESC;


# average income by education
SELECT
    Education,
    ROUND(AVG(Income), 2) AS average_income
FROM marketing_campaign
GROUP BY Education
ORDER BY average_income DESC;


# customer segmentation by income
SELECT
    CASE
        WHEN Income < 30000 THEN 'Low Income'
        WHEN Income <= 60000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(*) AS total_customers,
    ROUND(AVG(Income), 2) AS average_income
FROM marketing_campaign
GROUP BY income_group
ORDER BY average_income DESC;

# Highest-spending customers

SELECT
    ID,
    Education,
    Income,
    (MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds) AS total_spending
FROM marketing_campaign
ORDER BY total_spending DESC
LIMIT 10;


# ------ Campaign Performance -----
# Acceptance counts for all campaigns
SELECT
    SUM(AcceptedCmp1) AS campaign_1_acceptances,
    SUM(AcceptedCmp2) AS campaign_2_acceptances,
    SUM(AcceptedCmp3) AS campaign_3_acceptances,
    SUM(AcceptedCmp4) AS campaign_4_acceptances,
    SUM(AcceptedCmp5) AS campaign_5_acceptances,
    SUM(Response) AS latest_campaign_acceptances
FROM marketing_campaign;


# acceptance rates by campaign
SELECT
    'Campaign 1' AS campaign,
    SUM(AcceptedCmp1) AS accepted_customers,
    COUNT(*) AS total_customers,
    ROUND(AVG(AcceptedCmp1) * 100, 2) AS acceptance_rate
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 2',
    SUM(AcceptedCmp2),
    COUNT(*),
    ROUND(AVG(AcceptedCmp2) * 100, 2)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 3',
    SUM(AcceptedCmp3),
    COUNT(*),
    ROUND(AVG(AcceptedCmp3) * 100, 2)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 4',
    SUM(AcceptedCmp4),
    COUNT(*),
    ROUND(AVG(AcceptedCmp4) * 100, 2)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 5',
    SUM(AcceptedCmp5),
    COUNT(*),
    ROUND(AVG(AcceptedCmp5) * 100, 2)
FROM marketing_campaign

UNION ALL

SELECT
    'Latest Campaign',
    SUM(Response),
    COUNT(*),
    ROUND(AVG(Response) * 100, 2)
FROM marketing_campaign;

# ---- Shopping Channel Analysis ----
# total purchases by shoping channel 

SELECT
    SUM(NumWebPurchases) AS website_purchases,
    SUM(NumCatalogPurchases) AS catalog_purchases,
    SUM(NumStorePurchases) AS physical_store_purchases
FROM marketing_campaign;

# shopping channel performance by education
SELECT
    Education,
    SUM(NumWebPurchases) AS website_purchases,
    SUM(NumCatalogPurchases) AS catalog_purchases,
    SUM(NumStorePurchases) AS physical_store_purchases
FROM marketing_campaign
GROUP BY Education
ORDER BY Education;

# average purchases by shopping channel

SELECT
    ROUND(AVG(NumWebPurchases), 2) AS avg_web_purchases,
    ROUND(AVG(NumCatalogPurchases), 2) AS avg_catalog_purchases,
    ROUND(AVG(NumStorePurchases), 2) AS avg_store_purchases
FROM marketing_campaign;

# Customers with the highest number of purchases 
SELECT
    ID,
    Education,
    NumWebPurchases,
    NumCatalogPurchases,
    NumStorePurchases,
    ( NumWebPurchases + NumCatalogPurchases + NumStorePurchases) AS total_purchases
FROM marketing_campaign
ORDER BY total_purchases DESC
LIMIT 10;

# --- SQL Views for Power bi
# customer spending view 
CREATE OR REPLACE VIEW vw_customer_spending AS
SELECT
    ID,
    Education,
    Marital_Status,
    Income,
    MntWines,
    MntFruits,
    MntMeatProducts,
    MntFishProducts,
    MntSweetProducts,
    MntGoldProds,
    ( MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds ) AS total_spending
FROM marketing_campaign;

# campaign performance view 
CREATE OR REPLACE VIEW vw_campaign_performance AS

SELECT
    'Campaign 1' AS campaign_name,
    SUM(AcceptedCmp1) AS accepted_customers,
    COUNT(*) AS total_customers,
    AVG(AcceptedCmp1) AS acceptance_rate
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 2',
    SUM(AcceptedCmp2),
    COUNT(*),
    AVG(AcceptedCmp2)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 3',
    SUM(AcceptedCmp3),
    COUNT(*),
    AVG(AcceptedCmp3)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 4',
    SUM(AcceptedCmp4),
    COUNT(*),
    AVG(AcceptedCmp4)
FROM marketing_campaign

UNION ALL

SELECT
    'Campaign 5',
    SUM(AcceptedCmp5),
    COUNT(*),
    AVG(AcceptedCmp5)
FROM marketing_campaign

UNION ALL

SELECT
    'Latest Campaign',
    SUM(Response),
    COUNT(*),
    AVG(Response)
FROM marketing_campaign;

# customer segment view 

CREATE OR REPLACE VIEW vw_customer_segments AS
SELECT
    ID,
    Education,
    Marital_Status,
    Income,
    CASE
        WHEN Income < 30000 THEN 'Low Income'
        WHEN Income <= 60000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    ( MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds) AS total_spending,
    (NumWebPurchases + NumCatalogPurchases + NumStorePurchases ) AS total_purchases
FROM marketing_campaign;

# shopping channels view 

CREATE OR REPLACE VIEW vw_shopping_channels AS
SELECT
    ID,
    Education,
    Income,
    NumWebPurchases,
    NumCatalogPurchases,
    NumStorePurchases,
    ( NumWebPurchases + NumCatalogPurchases + NumStorePurchases) AS total_purchases
FROM marketing_campaign;



