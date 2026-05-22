# Telco-Customer-Churn-Analysis

📊 **Telco Customer Churn Analysis**

📌 **About the Project**

The goal is to understand why customers leave and identify simple patterns that could help improve customer retention.

🛠️ **Tools Used**

- SQL
- Python (Pandas)
- Power BI

📁 **Dataset**

- Source: https://www.kaggle.com/datasets/blastchar/telco-customer-churn

🔍 **Key Analysis**

**SQL Analysis**
- Total churned customers
- Churn rate
- Average monthly charges by churn status
- Churn by contract type
- Average tenure of churned customers
- Churn by gender
- Customers with tenure less than 12 months who churned
- Revenue lost from churned customers

**Data Cleaning (Python)**
- Removed null values
- Map Churn attribute ( Yes=1, No=0)

📈 **Dashboard**

<h1>Executive Overview</h1>

<img src="screenshots/Executive_Overview.png" style="display: block; margin-right: auto; margin-left: auto;">

<h2>Churn Analysis</h2>

<img src="screenshots/Churn_Analysis.png" style="display: block; margin-right: auto; margin-left: auto;">

💡 **Key Findings**

- Customers with month-to-month contracts have the highest churn rate.
- New customers (low tenure) are more likely to leave.
- Higher monthly charges are associated with increased churn.
- Fiber optic customers show higher churn than DSL customers.

⏯️ **How to Run the Project**

**Clone the repository**

```
git clone https://github.com/tsantalis02/telco-churn-analysis.git
```

**Open the project**

- Run the Jupyter Notebook files for the analysis
- Open the .pbix file in Power BI Desktop to view the dashboard

👤 **Author**

**Stergios Tsantalis**

GitHub: https://github.com/tsantalis02
