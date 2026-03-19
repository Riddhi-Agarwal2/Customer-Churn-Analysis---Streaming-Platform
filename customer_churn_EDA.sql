SELECT * FROM churn_data_clean;

--New columns--

ALTER TABLE churn_data_clean 
ADD COLUMN engagement_time VARCHAR(50);

UPDATE churn_data_clean
SET engagement_time = CASE
WHEN Avg_Daily_Watch_Time_Minutes > 120 THEN 'High'
WHEN Avg_Daily_Watch_Time_Minutes >= 60 THEN 'Medium'
ELSE 'Low'
END;


ALTER TABLE churn_data_clean
ADD COLUMN status VARCHAR(20);

UPDATE churn_data_clean
SET status = CASE
WHEN Days_Since_Last_Login > 30 THEN 'Inactive'
ELSE 'Active'
END;


ALTER TABLE churn_data_clean
ADD COLUMN age_group VARCHAR(50) ;

UPDATE churn_data_clean
SET age_group = CASE 
WHEN age > 50 THEN 'Above 50'
WHEN age >= 30 THEN '30-50'
ELSE 'Below 30' 
END;



--Exploratory data analysis--

--churn_rate--

SELECT
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2
) AS Churn_Rate
FROM churn_data_clean;

--INSIGHT: The overall churn rate is 42.73% which is high--


--churn by gender--
SELECT gender, COUNT(*) AS Total_customers,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customers
FROM churn_data_clean
GROUP BY gender;


--Churn by age group--
SELECT age_group,
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY age_group;

--churn by Status--
SELECT status, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY status;

--churn by engagement time--

SELECT engagement_time, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY engagement_time;

--churn by app rating--
SELECT app_rating, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY app_rating;

--churn by buffering issues--
SELECT buffering_issues, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY buffering_issues;


--churn by subscription plan--
SELECT subscription_plan, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY subscription_plan;

--churn by country--

SELECT country, 
SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM churn_data_clean
GROUP BY country
ORDER BY churned_customers DESC;

--churn by content satisfaction--
SELECT 
Content_Satisfaction,
COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM churn_data_clean
GROUP BY Content_Satisfaction
ORDER BY Content_Satisfaction;

--high risk customers--
SELECT *
FROM churn_data_clean
WHERE
Avg_Daily_Watch_Time_Minutes < 30
AND App_Rating <= 2
AND Buffering_Issues = 'Yes'
AND Content_Satisfaction <= 2;

SELECT * FROM churn_data_clean;
