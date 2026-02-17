
# 🛍️ Customer Shopping Behavior Analysis

## 📌 Project Overview
This project analyzes customer shopping behavior using transactional data from 3,900 purchases across multiple product categories.  
The objective is to uncover insights into customer spending patterns, product preferences, subscription behavior, and revenue trends to support data-driven business decisions.

The project covers the complete data analytics workflow — from data cleaning and exploratory analysis to SQL querying, dashboard creation, and business recommendations.

---

## 📊 Dataset Information
- **Total Records:** 3,900
- **Total Columns:** 18
- **Data Includes:**
  - Customer demographics (Age, Gender, Location, Subscription Status)
  - Purchase details (Item, Category, Amount, Season, Size, Color)
  - Shopping behavior (Discount Applied, Previous Purchases, Review Rating, Shipping Type)
- **Missing Values:** Found in Review Rating column (handled during cleaning)

---

## 🛠️ Tools & Technologies Used
- **Python** → Data Cleaning & Exploratory Data Analysis (EDA)
- **Pandas, NumPy, Matplotlib, Seaborn** → Data Processing & Visualization
- **SQL (PostgreSQL & MySQL)** → Business Query Analysis
- **Power BI** → Interactive Dashboard Development
- **PowerPoint** → Business Presentation & Reporting

---

## 🔄 Project Workflow

### 1️⃣ Data Cleaning & Preparation (Python)
- Loaded dataset using Pandas
- Handled missing values in review ratings
- Standardized column names
- Created new features (Age Groups, Purchase Frequency)
- Removed redundant columns
- Exported cleaned dataset to database

### 2️⃣ Exploratory Data Analysis (EDA)
- Customer distribution by gender and age
- Revenue patterns across categories
- Purchase behavior trends
- Subscription vs non-subscription comparison
- Discount usage analysis

### 3️⃣ SQL Analysis (PostgreSQL / MySQL)
Key business queries performed:

- Revenue by gender
- High-spending customers using discounts
- Top rated products
- Shipping type comparison
- Subscribers vs non-subscribers revenue
- Discount-dependent products
- Customer segmentation (New / Returning / Loyal)
- Revenue by age group
- Repeat buyers vs subscription behavior

### 4️⃣ Dashboard Development (Power BI)
An interactive dashboard was created to visualize:

- Total customers
- Average purchase amount
- Average review rating
- Revenue by category
- Customer segmentation
- Sales by age group
- Subscription insights

---

## 📈 Key Insights
- Loyal customers contribute the highest revenue.
- Express shipping users tend to spend more.
- Certain products depend heavily on discounts.
- Young adult customers generate significant revenue.
- Subscription status impacts purchase behavior patterns.

---

## 💡 Business Recommendations
- Improve subscription benefits to increase adoption.
- Implement loyalty programs for repeat customers.
- Optimize discount strategies to protect margins.
- Target high-value customer segments through marketing.
- Promote top-rated products for better conversion.

---

## 📊 Project Deliverables
- Cleaned Dataset
- Python Analysis Scripts
- SQL Query Files
- Power BI Dashboard
- Presentation (PPT)
- Final Report

---

## ▶️ How to Run the Project

### Step 1: Clone Repository
```bash
git clone https://github.com/yourusername/customer-shopping-analysis.git
cd customer-shopping-analysis 

Step 2: Install Dependencies
pip install pandas numpy matplotlib seaborn psycopg2

Step 3: Run Python Analysis
python eda_analysis.py

Step 4: Run SQL Queries

Import dataset into PostgreSQL or MySQL

Execute queries from sql_queries.sql

Step 5: Open Power BI Dashboard
Open .pbix file in Power BI Desktop
