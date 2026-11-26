# Customer Segmentation & Shopping Trends Analysis

[![GitHub license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Power BI](https://img.shields.io/badge/Power%20BI-Data%20Modeling%20%26%20DAX-yellow?logo=powerbi)](https://powerbi.microsoft.com/)
[![Excel](https://img.shields.io/badge/Excel-Advanced%20Analytics-green?logo=microsoftexcel)](https://www.microsoft.com/excel)
[![SQL](https://img.shields.io/badge/SQL-Data%20Extraction%20%26%20KPIs-orange?logo=postgresql)](./sql%20code/)
[![Dataset](https://img.shields.io/badge/Dataset-3%2C900%20Transactions-blueviolet)](#dataset-overview)

A comprehensive end-to-end data analytics and customer segmentation project analyzing **3,900 retail shopping transactions** across the United States. This project integrates **Excel data standardization**, **SQL exploratory querying**, **Power Query ETL transformations**, **Star Schema data modeling**, **advanced DAX formulation**, and **RFM customer clustering** to deliver actionable retail strategies.

---

## Table of Contents

- [Executive Summary](#executive-summary)
- [Key Business Objectives](#key-business-objectives)
- [Dataset Overview](#dataset-overview)
- [Data Pipeline & Star Schema Architecture](#data-pipeline--star-schema-architecture)
- [Key SQL Insights & Analysis](#key-sql-insights--analysis)
- [Power BI & DAX Measure Implementation](#power-bi--dax-measure-implementation)
- [Customer Segmentation & RFM Clustering](#customer-segmentation--rfm-clustering)
- [Targeted Marketing Campaigns](#targeted-marketing-campaigns)
- [Projected Business Impact](#projected-business-impact)
- [Repository File Structure](#repository-file-structure)
- [How to Use This Repository](#how-to-use-this-repository)
- [License & Acknowledgments](#license--acknowledgments)

---

## Executive Summary

Modern retail profitability relies on understanding customer purchasing habits, optimizing discount structures, and personalizing retention strategies. This project examines consumer behavior across product categories, seasons, generational cohorts, and geographic locations to answer three pivotal business questions:

1. **Where should discounts be strategically deployed** to maximize margins without cannibalizing full-price sales?
2. **How do age cohorts and seasons influence spending volume** and preferred payment methods?
3. **How can customers be segmented via RFM parameters** into distinct groups for high-conversion marketing?

---

## Key Business Objectives

- **Discount Optimization:** Identify high-margin categories with low discount penetration where promotional incentives can stimulate demand without eroding margins.
- **Demographic & Seasonal Spending Analysis:** Uncover generational spending variations (Gen Z, Millennials, Gen X, Baby Boomers+) and analyze how seasonal cycles and payment channels (Credit Card, PayPal, Venmo, Cash) impact basket size.
- **RFM Customer Segmentation:** Group shoppers into actionable cohorts (VIP Champions, Loyal Regulars, Discount Seekers, Young Trendsetters) to design tailored marketing campaigns.
- **Executive BI Reporting:** Provide interactive Power BI dashboards and KPI summary models in Excel for real-time stakeholder decision-making.

---

## Dataset Overview

The dataset contains **3,900 customer shopping records** across **19 transaction and demographic attributes**:

| Attribute | Data Type | Description |
| :--- | :--- | :--- |
| `Customer_ID` | Integer | Unique identifier for each shopper |
| `Age` | Integer | Customer age (range: 18 – 70) |
| `Gender` | Text | Shopper gender (Male / Female) |
| `Item_Purchased` | Text | Specific item bought (Blouse, Sweater, Jeans, Sandals, etc.) |
| `Category` | Text | Product category (`Clothing`, `Accessories`, `Footwear`, `Outerwear`) |
| `Purchase_Amount_USD` | Decimal / Numeric | Transaction value in USD |
| `Location` | Text | U.S. State / Territory of purchase |
| `Size` | Text | Apparel size (`S`, `M`, `L`, `XL`) |
| `Color` | Text | Item colorway |
| `Season` | Text | Purchasing season (`Winter`, `Spring`, `Summer`, `Fall`) |
| `Review_Rating` | Decimal | Product satisfaction rating (1.0 to 5.0 scale) |
| `Subscription_Status` | Text | Recurring membership status (`Yes` / `No`) |
| `Payment_Method` | Text | Method used for the transaction (`Credit Card`, `Cash`, `PayPal`, `Venmo`, `Bank Transfer`) |
| `Shipping_Type` | Text | Fulfillment type (`Standard`, `Express`, `Free Shipping`, `Next Day Air`, `2-Day Shipping`, `Store Pickup`) |
| `Discount_Applied` | Text | Promotional discount indicator (`Yes` / `No`) |
| `Promo_Code_Used` | Text | Promo voucher redemption (`Yes` / `No`) |
| `Previous_Purchases` | Integer | Lifetime transaction frequency / count |
| `Preferred_Payment_Method` | Text | Declared preferred payment channel |
| `Frequency_of_Purchases` | Text | Purchasing rhythm (`Weekly`, `Fortnightly`, `Monthly`, `Quarterly`, `Annually`) |

---

## Data Pipeline & Star Schema Architecture

### 1. Data Cleaning & Power Query ETL
- **Deduplication:** Validated uniqueness across `Customer_ID` and transaction signatures.
- **Missing Value Handling:** Verified null absence and defaulted historical counts to zero where necessary.
- **Data Standardization:** Trimmed text anomalies and formatted state names and categories.
- **Feature Engineering:** Created generational age cohorts:
  - **Gen Z:** Ages `18 – 25`
  - **Millennials:** Ages `26 – 35`
  - **Gen X:** Ages `36 – 50`
  - **Baby Boomers+:** Ages `51+`

### 2. Star Schema Dimensional Model

```
               +----------------------+
               |     DimCustomer      |
               +----------------------+
               | CustomerID (PK)      |
               | Age, Gender          |
               | Location             |
               | PaymentMethod        |
               | SubscriptionStatus   |
               | FrequencyOfPurchases |
               +----------+-----------+
                          |
                          | 1:N
                          v
+------------------+   +----------------------+   +------------------+
|    DimProduct    |   |    FactPurchases     |   |    DimSeason     |
+------------------+   +----------------------+   +------------------+
| ProductID (PK)   |<--| PurchaseID (PK)      |-->| SeasonID (PK)    |
| ItemPurchased    |   | CustomerID (FK)      |   | SeasonName       |
| Category         |   | ProductID (FK)       |   +------------------+
| Size, Color      |   | SeasonID (FK)        |
+------------------+   | ShippingID (FK)      |   +------------------+
                       | PurchaseAmount       |   |   DimShipping    |
                       | ReviewRating         |   +------------------+
                       | DiscountApplied      |-->| ShippingID (PK)  |
                       | PromoCodeUsed        |<--| ShippingType     |
                       | PreviousPurchases    |   +------------------+
                       +----------------------+
```

---

## Key SQL Insights & Analysis

SQL queries were executed to extract macro-level KPIs and validate category metrics:

### 1. Category Performance & Total Revenue
| Category | Total Orders | Avg Spend (USD) | Total Revenue (USD) |
| :--- | :---: | :---: | :---: |
| **Clothing** | 1,737 | $60.03 | **$104,264** |
| **Accessories** | 1,240 | $59.84 | **$74,200** |
| **Footwear** | 599 | $60.26 | **$36,093** |
| **Outerwear** | 324 | $57.17 | **$18,524** |
| **Total** | **3,900** | **$59.76** | **$233,081** |

### 2. Seasonal Spending Dynamics
| Season | Average Spend (USD) | Insight |
| :--- | :---: | :--- |
| **Winter** | **$64.23** | Highest basket size driven by cold-weather apparel and holiday shopping |
| **Fall** | **$62.36** | High back-to-season transitions and wardrobe updates |
| **Spring** | **$59.04** | Balanced mid-tier purchase volume |
| **Summer** | **$58.61** | Lower individual basket spend with higher frequency |

### 3. Top States by Average Customer Spend
- **Alaska:** $74.75 average spend
- **Rhode Island:** $72.62 average spend
- **Texas:** $72.55 average spend
- **Colorado:** $71.75 average spend
- **Arizona:** $70.80 average spend

*All queries are documented with reproducible scripts in [`sql code/customer_segmentation_analysis.sql`](./sql%20code/customer_segmentation_analysis.sql).*

---

## Power BI & DAX Measure Implementation

Key performance indicators and segment behaviors are driven by dedicated DAX calculations:

### Core Financial & Discount DAX Measures

```dax
// 1. Total Gross Revenue
TotalRevenue = 
SUM(FactPurchases[PurchaseAmount])

// 2. Revenue from Discounted Transactions
RevenueWithDiscount = 
CALCULATE(
    [TotalRevenue], 
    FactPurchases[DiscountApplied] = "Yes"
)

// 3. Revenue from Full-Price Transactions
RevenueNoDiscount = 
CALCULATE(
    [TotalRevenue], 
    FactPurchases[DiscountApplied] = "No"
)

// 4. Average Basket Value with Discount
AvgPurchaseWithDiscount = 
CALCULATE(
    AVERAGE(FactPurchases[PurchaseAmount]), 
    FactPurchases[DiscountApplied] = "Yes"
)

// 5. Promotional Discount Penetration Rate
DiscountPenetration = 
DIVIDE(
    CALCULATE(COUNTROWS(FactPurchases), FactPurchases[DiscountApplied] = "Yes"),
    COUNTROWS(FactPurchases),
    0
)

// 6. Discount Return on Investment (ROI)
DiscountROI = 
DIVIDE(
    [RevenueWithDiscount] - [RevenueNoDiscount], 
    [RevenueNoDiscount],
    0
)
```

### Demographic & Geographic DAX Measures

```dax
// 7. Generational Average Spend
AvgSpendByAge = 
AVERAGEX(
    VALUES(DimCustomer[AgeGroup]), 
    CALCULATE(AVERAGE(FactPurchases[PurchaseAmount]))
)

// 8. Seasonal Spend Distribution
SpendBySeason = 
CALCULATE(
    [TotalRevenue], 
    ALLEXCEPT(DimSeason, DimSeason[SeasonName])
)

// 9. Credit Card Spending Penetration
CardSpending = 
CALCULATE(
    [TotalRevenue], 
    DimCustomer[PaymentMethod] = "Credit Card"
)

// 10. Location Relative Impact Index
LocationIndex = 
DIVIDE(
    [TotalRevenue], 
    CALCULATE([TotalRevenue], ALL(DimCustomer[Location])),
    0
)
```

---

## Customer Segmentation & RFM Clustering

Customers were clustered into four core behavioral cohorts using Recency (frequency proxy), Frequency, and Monetary indices:

```mermaid
flowchart TD
    AllCustomers["Total Customer Base (3,900)"] --> VIP["VIP Champions"]
    AllCustomers --> Regulars["Loyal Regulars"]
    AllCustomers --> Seekers["Discount Seekers"]
    AllCustomers --> Trendsetters["Young Trendsetters"]

    VIP --> VIP_Act["Exclusive collections, VIP perks, premium concierge"]
    Regulars --> Reg_Act["Cross-selling bundles, loyalty incentives, subscriptions"]
    Seekers --> Seek_Act["Flash sales, clearance promotions, urgency discounts"]
    Trendsetters --> Trend_Act["Social-first ads, influencer lookbooks, UGC campaigns"]
```

| Segment | Demographic & Purchasing Traits | Dominant Factors | Strategic Objective |
| :--- | :--- | :--- | :--- |
| **VIP Champions** | Top tier frequency, high basket value, high subscription rate | Frequency + Monetary | **Retention & Lifetime Value:** Early collection access, exclusive VIP sales, premium perks |
| **Loyal Regulars** | Consistent order frequency, moderate ticket size, high satisfaction | Order Repeat Rate | **Basket Expansion:** Bundle offers (`Buy 2 Get 15% Off`), tiered free-shipping thresholds |
| **Discount Seekers** | High discount & promo code responsiveness, low full-price order rate | Price Elasticity | **Volume Drivers:** Flash sales (24–48 hr urgency), clearance pushes, cart-abandonment coupons |
| **Young Trendsetters** | Ages 18–35 (Gen Z & Millennials), strong seasonal appetite, digital payments | Age Cohort + Season | **Brand Engagement:** TikTok / Instagram creator campaigns, seasonal lookbooks, viral UGC |

---

## Targeted Marketing Campaigns

```
+-----------------------------------------------------------------------------------------+
|                               CAMPAIGN BLUEPRINTS                                       |
+--------------------------+-----------------------+------------------+-------------------+
| Campaign                 | Target Segment        | Primary Channels | Core Offer        |
+--------------------------+-----------------------+------------------+-------------------+
| 1. VIP Premier Club      | VIP Champions         | Email, In-App    | Concierge Access  |
| 2. Loyalty Value Booster | Loyal Regulars        | Email, SMS       | Volume Bundles    |
| 3. Flash Velocity Sales  | Discount Seekers      | Push, Social Ads | 48-Hour Markdown  |
| 4. #MyStyle Seasonal Hub | Young Trendsetters    | TikTok, IG Reels | Influencer Styles |
+--------------------------+-----------------------+------------------+-------------------+
```

---

## Projected Business Impact

Based on the implemented segmentation model and discount restructuring:

- **10% – 15% Revenue Growth:** Eliminating unnecessary markdowns on high-performing accessories and clothing lines while strategically targeting price-sensitive shoppers.
- **20% – 25% Increase in Marketing ROI:** Eliminating generic ad spend by routing segment-specific creative through the highest-converting marketing channels.
- **Reduction in Customer Churn:** Continuous identification of at-risk VIPs and automated re-engagement triggers.
- **Optimized Inventory Turnover:** Aligning seasonal procurement schedules with observed peak buying windows (Fall and Winter spikes).

---

## Repository File Structure

```plaintext
Customer-Segmentation-Analysis/
├── Customer_Segmentation_PowerBI_Guide.pdf  # Comprehensive Power BI implementation guide & architecture
├── project_shopping_trends.csv              # Core raw dataset (3,900 shopping transactions)
├── std data.csv                             # Standardized customer demographic & age cohort dataset
├── excel data.xlsx                          # Master Excel workbook with pivot tables, KPI summary & charts
├── clean data final.xlsx                    # Cleaned, standardized multi-sheet consolidated dataset
├── clean data.xlsx                          # Intermediate data preparation sheet
├── clean data 11.xlsx                       # Data validation version 1.1
├── clean data 12.xlsx                       # Data validation version 1.2
├── both data.xlsx                           # Merged relational tables
├── both data 1.xlsx                         # Merged relational tables iteration 1
├── project_shopping_trends data .xlsx       # Formatted raw shopping trends sheet
├── Q5_Update_Allergies_NKA.csv              # Assignment reference dataset
├── sql code/                                # SQL extraction queries and query outputs
│   ├── customer_segmentation_analysis.sql   # Complete SQL query collection
│   ├── sql code.csv                         # Query Output: Location vs. Average Spend
│   ├── sql code 1.csv                       # Query Output: Season vs. Average Spend
│   ├── sql code 2.csv                       # Query Output: Age vs. Average Spend
│   ├── sql code 3.csv                       # Query Output: Category Performance & Revenue
│   └── sql code 4.csv                       # Query Output: Total Customer Count (3,900)
├── .gitignore                               # Ignored temporary office locks and system files
├── LICENSE                                  # MIT License
└── README.md                                # Project documentation and methodology
```

---

## How to Use This Repository

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/salmanm-11/Customer-Segmentation-Analysis.git
   cd Customer-Segmentation-Analysis
   ```

2. **Explore Data via Excel:**
   - Open [`excel data.xlsx`](./excel%20data.xlsx) or [`clean data final.xlsx`](./clean%20data%20final.xlsx) to inspect pivot tables, summary KPIs, and category summaries.

3. **Execute SQL Queries:**
   - Run [`sql code/customer_segmentation_analysis.sql`](./sql%20code/customer_segmentation_analysis.sql) in your preferred SQL client (PostgreSQL, MySQL, SQL Server, Snowflake, or BigQuery) by importing [`project_shopping_trends.csv`](./project_shopping_trends.csv).

4. **Review Power BI Implementation Architecture:**
   - Refer to [`Customer_Segmentation_PowerBI_Guide.pdf`](./Customer_Segmentation_PowerBI_Guide.pdf) for step-by-step guidance on creating the Star Schema, DAX metrics, and visual layout.

---

## License & Acknowledgments

- **Author:** [Salman Mohammed ](https://github.com/salmanm-11)
- **License:** Released under the [MIT License](LICENSE).
