# Customer-Churn-Analysis---Streaming-Platform
End-to-end customer churn analysis using SQL and Power BI with data cleaning, EDA, dashboard, insights, and business recommendations.

📊 Customer Churn Analysis – Streaming Platform
📌 Problem Statement:
Customer churn is a major challenge for streaming platforms as it directly impacts revenue and growth. The company is experiencing a high churn rate, and it is important to identify the key factors influencing customer churn.

🎯 Business Objectives:
• Analyze customer behavior and identify churn patterns
• Identify key factors affecting customer retention
• Measure revenue loss due to churn
• Provide actionable recommendations to reduce churn
• Improve customer satisfaction and engagement

📂 Dataset Description
A synthetic dataset of 800 customers was created to simulate real-world streaming platform data.

Features:
1. Customer Information: Customer_ID, Age, Gender, Country
2. Subscription Details: Subscription_Plan, Monthly_Price, Start Date, Tenure
3. Engagement Metrics:
   Avg_Daily_Watch_Time_Minutes
   Shows_Watched_Per_Month
4. User Experience:
   App_Rating
   Buffering_Issues
   Customer_Support_Calls
   Content_Satisfaction
5. Behavior Metrics:
   Recommendation_Click_Rate
   Days_Since_Last_Login
6. Target Variable: Churn (Yes/No)

🧹 Data Cleaning (SQL):
The dataset contained ~30% messy data, including:
• Null values
• Duplicate records
• Inconsistent categories (e.g., “none”, “Unknown”)
• Incorrect data types

Cleaning Steps:
1. Removed duplicate records while keeping one instance
2. Handled null values using appropriate replacements
3. Standardized categorical values
4. Corrected data types (numeric, date formats)
5. Verified data integrity after cleaning

🔍 Exploratory Data Analysis (EDA)
EDA was performed using SQL to understand patterns and relationships.

Key Analysis Performed:
1. Churn rate calculation
2. Churn by subscription plan
3. Churn by engagement levels
4. Churn by age groups
5. Churn by country
6. Impact of buffering issues on churn
7. Relationship between watch time and churn

📊 Dashboard (Power BI)
An interactive dashboard was created to visualize insights.

Key KPIs:
1.Total Customers
2.Churn Rate
3.Churned Customers
4.Revenue Loss
5.Average Satisfaction
6.Average App Rating
7.Buffering Customers

Visualizations:

•Revenue Loss by Subscription Plan
•Churn by Engagement Time
•Churn by Watch Behavior (Scatter Plot)
•Churn by Age Group
•Churn by Country
•Churn by Buffering Issues

🧠 Key Insights

1.High churn rate (~43%) indicates strong retention challenges
2.Low engagement is a major driver of churn
3.Buffering issues significantly increase churn probability
4.Premium users contribute the highest revenue loss
5.Low satisfaction and app ratings correlate with higher churn

💡 Business Recommendations

1.Enhance content recommendation systems to improve engagement
2.Optimize streaming performance to reduce buffering issues
3.Focus on retaining high-value (Premium) customers
4.Improve UI/UX and overall app experience
5.Provide region-specific content for high churn regions

📈 Conclusion

Customer churn is primarily driven by low engagement, poor user experience, and technical issues. Addressing these factors can significantly reduce churn and improve revenue retention.

🛠 Tools Used
SQL (PostgreSQL)
Power BI


