# Customer Churn Analysis

## Project Overview

Customer churn is one of the most critical business challenges faced by subscription-based companies. This project analyzes customer churn patterns using a telecom customer dataset containing 7,043 customer records.

The objective of this analysis is to identify key factors contributing to customer churn and provide actionable business recommendations to improve customer retention.

---

## Dataset Information

* Total Customers: 7,043
* Features: 33
* Source: IBM Telco Customer Churn Dataset
* Format: Excel (.xlsx)

### Key Attributes

* Customer Demographics
* Contract Type
* Tenure
* Monthly Charges
* Total Charges
* Internet Services
* Payment Method
* Churn Status

---

## Technologies Used

* Python
* Pandas
* NumPy
* Matplotlib
* Seaborn
* SQL
* Power BI

---

## Project Workflow

### 1. Data Collection

Imported and explored customer churn dataset.

### 2. Data Cleaning

* Missing value detection
* Data type verification
* Data consistency checks

### 3. Exploratory Data Analysis

Performed analysis on:

* Churn distribution
* Contract type impact
* Monthly charges
* Customer tenure
* Payment methods

### 4. Data Visualization

Generated visual insights using:

* Count plots
* Distribution charts
* Comparative analysis graphs

### 5. Business Insights

Identified major churn drivers and retention opportunities.

---

## Key Findings

### Contract Type

Customers with month-to-month contracts exhibit higher churn rates compared to customers with long-term contracts.

### Customer Tenure

Customers with lower tenure are more likely to churn.

### Monthly Charges

Higher monthly charges show a positive relationship with churn.

### Customer Retention

Long-term contracts contribute significantly to customer retention.

---

## Business Recommendations

1. Introduce incentives for annual contracts.
2. Launch loyalty programs for long-term customers.
3. Monitor high-risk customer segments.
4. Improve onboarding experience for new customers.
5. Offer targeted retention campaigns.

---

## Project Structure

Customer-Churn-Analysis/

├── data/

├── sql/

├── churn_analysis.py

├── churn_distribution.png

├── contract_vs_churn.png

├── INSIGHTS.md

├── requirements.txt

└── README.md

---

## How to Run

Install required packages:

pip install -r requirements.txt

Run analysis:

python churn_analysis.py

---

## Author

Anurag Srivastava

Aspiring Data Analyst