
-- TELCO CUSTOMER CHURN — SQL EXPLORATION
-- Dataset: IBM Telco Customer Churn (Kaggle)
-- Tool: MYSQL
-- -------------------------------------------------------------------
-- Q1) Overall churn rate
SELECT COUNT(*) as total_customers,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as Churned,
ROUND(100 * SUM(CASE WHEN `Churn Label`= 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate FROM churn;

-- Q2)  Churn rate by contract type
SELECT Contract,COUNT(*) as total_customers,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) AS churned,
ROUND(100*SUM(CASE WHEN `Churn Label` = 'yes' THEN 1 ELSE 0 END)/COUNT(*),2) as Churn_rate
FROM churn
GROUP BY Contract
ORDER BY Churn_rate DESC;
-- Insight: month-to-month customers churn at 14x the rate of
-- two-year customers. Biggest lever for retention.

-- QUERY 3: Churn by tenure band
-- New customers are the highest-risk group. This proves it.

SELECT
CASE
	WHEN `Tenure Months` Between 1 AND 12 THEN '1-12 Months'
    WHEN `Tenure Months` Between 13 AND 24 THEN '13-24 Months'
	WHEN `Tenure Months` Between 25 AND 36 THEN '25-36 Months'
    WHEN `Tenure Months` Between 37 AND 48 THEN '37-48 Months'
	WHEN `Tenure Months` Between 49 AND 60 THEN '49-60 Months'
    ELSE '60+ Months'
    END AS tenure_band,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS churn_rate
FROM churn 
GROUP BY tenure_band
ORDER BY churn_rate DESC;

-- churn drops sharply after 12 months.
-- Insight: the first year is the critical retention window.

-- Q4) QUERY 4: Churn by internet service type
-- Compares Fiber optic vs DSL vs No internet customers.
    Select * From churn;
Select `Internet Service` as internet_service,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS churn_rate,
Round(AVG(`Monthly Charges`),2) as monthlycharges
FROM churn
GROUP BY  internet_service
ORDER BY churn_rate DESC;
-- Fibre Optic has ~42% of churn_rate inspite of premium service.

-- Q5) QUERY 5: Churn by payment method
-- Reveals which payment behaviours signal higher churn risk.
select `Payment Method` as payment_method,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS churn_rate
FROM churn
GROUP BY  payment_method
ORDER BY churn_rate DESC;
-- result: Electronic check has ~45% churn far higher than credit card auto-pay (~15%).
-- Insight: manual payment methods correlate with disengagement.

-- Q6): Monthly charges — churned vs retained customers
-- Quantifies the price sensitivity of churned customers.
Select `Churn Value`,COUNT(*) as total_customers,
Round(Min(`Monthly Charges`),2) as Min_monthly_charges,
Round(Max(`Monthly Charges`),2) as Max_monthly_charges,
Round(AVG(`Monthly Charges`),2) as avg_monthly_charges,
Round(AVG(CAST(`Total Charges` AS REAL)),2) as avg_total_chares
FROM churn
where `Total Charges` !=' '
group by `Churn Value`;
-- insight: higher charges = churn risk

-- Q7): Impact of add-on services on churn
-- Do customers with more services stay longer

Select `Online Security`,`Tech Support`,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
ROUND(100* SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate
FROM churn 
WHERE `Online Security` != 'No internet service' AND `Tech Support` != 'No internet service'
GROUP BY `Online Security`,`Tech Support`
ORDER BY churn_rate desc;
-- insight: add-on services helps for customer retaintion.

-- Q8): Senior citizen churn analysis
-- Are senior customers a higher-risk segment?
Select `Senior Citizen`,
COUNT(*) as total_customers,
SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
ROUND(100* SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as Churn_rate,
ROUND(AVG(`Monthly Charges`),2) as avg_monthly_charges
FROM churn
GROUP By `Senior CItizen`
ORDER BY Churn_rate desc;
-- Seniors churn at ~42% than non-seniors at ~24%. Although they are only 16% of total population.

 -- QUERY 9: High-risk customer segment (multi-condition)
 Select `Contract`,`Internet Service`,`Payment method`,
 COUNT(*) as total_customers,
 SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END) as churned,
 ROUND(100* SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate
 FROM churn
 WHERE `Contract` = 'Month-to-month' 
 AND `Internet Service` = 'Fiber optic'
 AND `Tenure Months` < 12
 GROUP BY `Contract`,`Internet Service`,`Payment method`
 HAVING COUNT(*) >20
 ORDER BY churn_rate desc;
 -- This is the segment where the retention campaign to target first.
 
  -- Q10: Churn rate ranked by multiple dimensions (window fn) Uses RANK() to identify the top-churning sub-segments.
  WITH segment_summary AS (
  Select 'Contract' as dimension,`Contract` as type,
  ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate
  FROM churn
  GROUP BY `Contract`
  
  UNION ALL
  
  SELECT 'Internet Service',`Internet Service`,
  ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate
  FROM churn
  GROUP BY `Internet Service`
  
  UNION ALL
  
  SELECT 'Payment Method',`Payment Method`,
  ROUND(100 * SUM(CASE WHEN `Churn Label` = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) as churn_rate
  FROM churn
  GROUP BY `Payment Method`
  )
  
  Select dimension,type,churn_rate,
  RANK() OVER (partition by dimension ORDER BY churn_rate) as rank_within_dimension
  FROM segment_summary
  ORDER BY dimension,rank_within_dimension DESC;
  
  -- clean ranked leaderboard of churn rates across all dimensions in one result set.
  -- ------------------------------------------------------------------------------------------------------------------------

