-- ==============================================================================
-- Project: Customer Segmentation & Shopping Trends Analysis
-- Dataset: 3,900 Retail Shopping Transactions
-- Description: SQL queries for exploratory data analysis, KPI generation,
--              customer cohort segmentation, discount evaluation, and geo-analysis.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Total Customer & Transaction Count
-- Maps to: sql code 4.csv
-- ------------------------------------------------------------------------------
SELECT 
    COUNT(*) AS total_customers
FROM customer_shopping_trends;


-- ------------------------------------------------------------------------------
-- 2. Category Performance: Volume, Average Spend, and Total Revenue
-- Maps to: sql code 3.csv
-- Identifies top-grossing and high-volume retail categories.
-- ------------------------------------------------------------------------------
SELECT 
    Category,
    COUNT(*) AS total_orders,
    ROUND(AVG(Purchase_Amount_USD), 4) AS avg_spend,
    SUM(Purchase_Amount_USD) AS total_revenue
FROM customer_shopping_trends
GROUP BY Category
ORDER BY total_revenue ASC;


-- ------------------------------------------------------------------------------
-- 3. Seasonal Spending Patterns
-- Maps to: sql code 1.csv
-- Evaluates purchasing fluctuations across Winter, Fall, Spring, and Summer.
-- ------------------------------------------------------------------------------
SELECT 
    Season,
    ROUND(AVG(Purchase_Amount_USD), 4) AS avg_spend
FROM customer_shopping_trends
GROUP BY Season
ORDER BY avg_spend DESC;


-- ------------------------------------------------------------------------------
-- 4. Age-Based Average Spend Analysis
-- Maps to: sql code 2.csv
-- Analyzes spend per individual customer age (18 to 70).
-- ------------------------------------------------------------------------------
SELECT 
    Age,
    ROUND(AVG(Purchase_Amount_USD), 4) AS avg_spend
FROM customer_shopping_trends
GROUP BY Age
ORDER BY Age ASC;


-- ------------------------------------------------------------------------------
-- 5. Geographic & State-Level Spending Benchmarks
-- Maps to: sql code.csv
-- Highlights top revenue-generating and highest average-spend locations.
-- ------------------------------------------------------------------------------
SELECT 
    Location,
    ROUND(AVG(Purchase_Amount_USD), 4) AS avg_spend
FROM customer_shopping_trends
GROUP BY Location
ORDER BY avg_spend DESC;


-- ------------------------------------------------------------------------------
-- 6. Discount Effectiveness & Revenue Comparison
-- Evaluates performance with and without discount application across categories.
-- ------------------------------------------------------------------------------
SELECT 
    Category,
    Discount_Applied,
    COUNT(*) AS order_count,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_purchase_amount,
    SUM(Purchase_Amount_USD) AS category_revenue
FROM customer_shopping_trends
GROUP BY Category, Discount_Applied
ORDER BY Category, Discount_Applied DESC;


-- ------------------------------------------------------------------------------
-- 7. Age Demographic Cohorts & Spend Breakdown
-- Aggregates ages into generational cohorts (Gen Z, Millennials, Gen X, Boomers+)
-- ------------------------------------------------------------------------------
SELECT 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN 'Gen Z (18-25)'
        WHEN Age BETWEEN 26 AND 35 THEN 'Millennials (26-35)'
        WHEN Age BETWEEN 36 AND 50 THEN 'Gen X (36-50)'
        ELSE 'Baby Boomers+ (51+)'
    END AS Age_Group,
    COUNT(*) AS customer_count,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend,
    SUM(Purchase_Amount_USD) AS total_spend
FROM customer_shopping_trends
GROUP BY 
    CASE 
        WHEN Age BETWEEN 18 AND 25 THEN 'Gen Z (18-25)'
        WHEN Age BETWEEN 26 AND 35 THEN 'Millennials (26-35)'
        WHEN Age BETWEEN 36 AND 50 THEN 'Gen X (36-50)'
        ELSE 'Baby Boomers+ (51+)'
    END
ORDER BY total_spend DESC;


-- ------------------------------------------------------------------------------
-- 8. Subscription Status vs. Customer Loyalty & Spend
-- Assesses whether active subscribers exhibit higher frequency & basket size.
-- ------------------------------------------------------------------------------
SELECT 
    Subscription_Status,
    COUNT(*) AS customer_count,
    ROUND(AVG(Previous_Purchases), 2) AS avg_previous_purchases,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend,
    SUM(Purchase_Amount_USD) AS total_revenue
FROM customer_shopping_trends
GROUP BY Subscription_Status;


-- ------------------------------------------------------------------------------
-- 9. Payment Method Preferences & Channel Share
-- Identifies transactional preferences (Credit Card, PayPal, Venmo, Cash, etc.)
-- ------------------------------------------------------------------------------
SELECT 
    Payment_Method,
    COUNT(*) AS transactions,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_transaction_value,
    SUM(Purchase_Amount_USD) AS total_volume
FROM customer_shopping_trends
GROUP BY Payment_Method
ORDER BY total_volume DESC;


-- ------------------------------------------------------------------------------
-- 10. Shipping Method vs. Review Rating & Order Value
-- Examines fulfillment satisfaction across Free Shipping, Express, Next Day Air, etc.
-- ------------------------------------------------------------------------------
SELECT 
    Shipping_Type,
    COUNT(*) AS total_shipments,
    ROUND(AVG(Review_Rating), 2) AS avg_rating,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_spend
FROM customer_shopping_trends
GROUP BY Shipping_Type
ORDER BY total_shipments DESC;
