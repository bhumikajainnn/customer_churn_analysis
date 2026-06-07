                                    -- -- EXPLORATORY DATA ANALYSIS -- --
-- =======================================
-- FEATURE SELECTION APPROACH FOR ANALYSIS
-- =======================================
-- Not all variables were analyzed in depth.
-- Focus was given to Contract, Tenure, Charges, Payment Method and Tech Support
-- Because these variables showed stronger relationships with churn
-- and provided more actionable business insights.
--
-- Other variables were explored during the initial analysis
-- but were not included because they exhibited weaker relationships with churn 
-- or offered limited business actionability.

-- =========================
-- 1. Overall Churn Rate
-- =========================

SELECT 
    Churn,
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_analysis) AS percentage
FROM churn_analysis
GROUP BY churn;

-- INSIGHT:
-- Shows total proportion of churned vs retained customers.
-- Establishes baseline churn level in dataset.


-- =========================
-- 2. Churn by Contract
-- =========================

SELECT 
    Contract,
    Churn,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Contract) AS percentage
FROM churn_analysis
GROUP BY Contract, Churn
ORDER BY Contract;

-- INSIGHT:
-- Month-to-month customers have the highest churn percentage.
-- Longer contracts (1–2 year) show lower churn rates.
-- Contract type is strongly associated with churn distribution.


-- =========================
-- 3. Churn by Tenure Group
-- =========================

SELECT
    Tenure_Group,
    Churn,
    COUNT(*) * 100.0 /
    SUM(COUNT(*)) OVER(PARTITION BY Tenure_Group)
FROM churn_analysis
GROUP BY Tenure_Group, Churn;

-- INSIGHT:
-- 0–6 months group has the highest churn concentration.
-- Churn decreases as tenure increases.
-- Indicates churn is concentrated in early customer lifecycle.


-- =========================
-- 4. Churn vs Charges
-- =========================

SELECT 
    Churn,
    AVG(MonthlyCharges) AS avg_monthly_charges,
    AVG(TotalCharges) AS avg_total_charges
FROM churn_analysis
GROUP BY Churn;

-- INSIGHT:
-- Churned and retained customers show differences in: Average MonthlyCharges, Average TotalCharges
-- Indicates a relationship between pricing level and churn behavior.


-- =========================
-- 5. Churn by Tech Support
-- =========================

SELECT 
    TechSupport,
    Churn,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY TechSupport) AS percentage
FROM churn_analysis
GROUP BY TechSupport, Churn;

-- INSIGHT:
-- Customers without Tech Support have higher churn percentage.
-- Customers with Tech Support show lower churn rates.
-- Suggests service support is associated with retention

-- =========================
-- 6. Churn by Payment Method
-- =========================

SELECT 
    PaymentMethod,
    Churn,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY PaymentMethod) AS percentage
FROM churn_analysis
GROUP BY PaymentMethod, Churn;

-- INSIGHT:
-- Churn varies significantly across payment methods.
-- Electronic check shows the highest churn proportion.
-- Automated payment methods show lower churn rates.

-- =========================
-- 7. Contract × Tenure × Churn
-- =========================

SELECT
    Contract,
    Tenure_Group,
    Churn,
    COUNT(*) * 100.0 /
    SUM(COUNT(*)) OVER(PARTITION BY Tenure_Group, Contract) AS percentage
FROM churn_analysis
GROUP BY Tenure_Group, Contract, Churn;

-- INSIGHT:
-- Highest churn occurs in month-to-month + low tenure customers.
-- Lowest churn occurs in long-term contract + high tenure customers.
-- Shows strong interaction between lifecycle and contract type.



-- =========================
-- 8. Contract × PaymentMethod × Churn
-- =========================

SELECT
         PaymentMethod,
         Contract,
         Churn,
         COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Contract,PaymentMethod) AS percentage
FROM churn_analysis 
GROUP BY Contract, PaymentMethod, Churn 
ORDER BY Contract, PaymentMethod, Churn

-- INSIGHT:
-- Churn is not driven by payment method alone—it changes depending on contract type.
-- Month-to-month contracts combined with electronic check show the highest churn concentration.
-- Long-term contracts (1–2 year) significantly reduce churn across all payment methods.
-- Even within the same payment method, churn varies strongly based on contract type.



-- =========================
-- FINAL INSIGHTS
-- =========================

-- 1. The overall churn rate is 26.54%, meaning approximately one in four
--    customers discontinued the service, indicating a significant retention challenge.

-- 2. Contract type is one of the strongest predictors of churn.
--    Month-to-month customers have a churn rate of 42.71%, compared to
--    11.27% for one-year contracts and only 2.83% for two-year contracts.

-- 3. Customer churn is heavily concentrated in the early stages of the customer lifecycle.
--    Customers with tenure below 6 months show the highest churn rate (54.27%),
--    while customers with tenure above 24 months show a much lower churn rate (14.04%).

-- 4. Churned customers pay higher average monthly charges ($74.44) than retained
--    customers ($61.27), suggesting that higher recurring costs may increase churn risk.
--    However, churned customers have lower average total charges due to shorter tenure.

-- 5. Technical support is strongly associated with retention.
--    Customers without Tech Support show a churn rate of 41.64%, whereas customers
--    with Tech Support show a churn rate of only 15.17%.

-- 6. Payment method influences churn behavior.
--    Electronic check customers exhibit the highest churn rate (45.29%),
--    while customers using automatic payment methods show substantially lower churn
--    rates of around 15–17%.

-- 7. The highest-risk customer segment consists of low-tenure customers on
--    month-to-month contracts, where churn reaches 56.15%.
--    In contrast, customers on two-year contracts maintain extremely high retention
--    rates regardless of tenure.

-- 8. Contract type has a stronger relationship with churn than payment method alone.
--    Although Electronic Check users generally churn more, churn drops significantly
--    when customers move from month-to-month plans to one-year or two-year contracts.
--    For example, Electronic Check churn decreases from 53.73% under month-to-month
--    contracts to only 7.74% under two-year contracts.


-- =========================
-- BUSINESS RECOMMENDATIONS
-- =========================

-- 1. Encourage month-to-month customers to switch to long-term contracts
--    through discounts and loyalty incentives.

-- 2. Strengthen onboarding and engagement efforts during the first
--    six months of the customer lifecycle.

-- 3. Identify high-charge customers and provide targeted retention
--    offers to reduce churn risk.

-- 4. Promote Tech Support services, as customers using Tech Support
--    demonstrate significantly higher retention rates.

-- 5. Investigate the causes of high churn among Electronic Check users
--    and encourage migration to automated payment methods where appropriate.

