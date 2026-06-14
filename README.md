# Customer Churn Analysis — Telco Dataset

A data analysis project investigating why customers leave a telecom company, identifying high-risk customer segments, and producing actionable retention recommendations using SQL, Python, and Power BI.

---

## Business Problem

The company is losing approximately 1 in 4 customers annually (26.5% churn rate), translating into significant recurring revenue loss. This project answers three questions:

1. **How severe is the churn problem, and how does it compare to industry norms?**
2. **Which customer segments are most likely to churn?**
3. **What specific, actionable steps can reduce churn?**

---

## Dataset

- **Source:** [IBM Telco Customer Churn dataset](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) (Kaggle)
- **Size:** 7,043 customers, 21 features
- **Target variable:** `Churn` (Yes/No)
- **Key features:** Contract type, tenure, Internet service, payment method, monthly/total charges, add-on services (Online Security, Tech Support, etc.), demographics (gender, senior citizen status)

---

## Tools & Tech Stack

| Tool | Purpose |
|---|---|
| **MySQL 8.0** | Data storage, exploratory SQL queries, window functions |
| **Python (pandas, matplotlib, seaborn)** | Data cleaning, exploratory data analysis, statistical correlation |
| **Google Colab** | Notebook environment for EDA |
| **Power BI** | Interactive 3-page dashboard with DAX measures, drill-through, and navigation |

---

## Project Structure

```
churn-analysis/
│
├── data/
│   └── WA_Fn-UseC_-Telco-Customer-Churn.csv     # Raw dataset
│
├── sql/
│   └── churn_sql_exploration.sql                # 10 annotated SQL queries
│
├── results/                                     # CSV exports from SQL queries
│   ├── 01_overall_churn_rate.csv
│   ├── 02_churn_by_contract.csv
│   └── ... (10 total)
│
├── notebooks/
│   └── churn_eda.ipynb                          # Python EDA (Google Colab)
│
├── dashboard/
│   ├── churn_dashboard.pbix                     # Power BI file
│   └── churn_dashboard.pdf                      # Static export
│
├── images/
│   └── (dashboard screenshots)
│
└── README.md
```

---

## Methodology

### 1. SQL Exploration (MySQL)

Wrote 10 progressively deeper queries starting from the overall churn rate, moving through segment-level breakdowns (contract type, tenure, internet service, payment method), and ending with a multi-condition high-risk segment query and a ranked leaderboard using `RANK() OVER (PARTITION BY ...)`. 

### 2. Python EDA (Google Colab)

Loaded the raw dataset, fixed a data quality issue in the `TotalCharges` column (stored as text with blank values for new customers), and built visualizations for churn by contract, tenure, and monthly charges. Ran a correlation analysis between tenure, monthly charges, and churn.

### 3. Power BI Dashboard

Built a 3-page interactive dashboard:

- **Page 1 — Overview:** Headline KPIs, churn by contract type, churn by tenure band
- **Page 2 — Segment Deep Dive:** Churn by internet service, payment method, add-on services, and senior citizen status, with synced slicers
- **Page 3 — Risk & Recommendations:** High-risk segment KPIs, scatter plot of monthly charges vs. tenure colored by churn, filtered breakdown table, and business recommendations

Pages are connected via navigation buttons, synced slicers, and a drill-through from Page 1's contract chart into Page 3.

---

## Key Findings

1. **Overall churn rate is 26.5%** (1,869 of 7,043 customers)  above the typical telecom industry range of 15-25%.

2. **Contract type is the strongest churn predictor.** Month-to-month customers churn at **42.7%**, compared to 11.3% for one-year contracts and just 2.8% for two-year contracts  a 15x difference between the extremes.

3. **The first 12 months are the highest-risk window.** Churn rate is highest among customers with under 12 months of tenure and drops sharply after the first year, confirmed by a negative correlation between tenure and churn (r = -0.35).

4. **Fiber optic customers churn the most among internet service types** (~42%), despite being the premium offering and pay more on average, with churned customers paying ~$74/month vs ~$61/month for retained customers (r = +0.19 between monthly charges and churn).

5. **Payment method is a behavioral churn signal.** Electronic check users churn at ~45%, nearly 3x the rate of customers on automatic credit card payments (~15%).

6. **Add-on services increase stickiness.** Customers without Online Security or Tech Support churn significantly more than those with both services active.

7. **Senior citizens are a disproportionately high-risk segment**, churning at 41.7% vs. 23.7% for non-seniors, despite being a smaller share of the customer base.

8. **The combined high-risk segment** month-to-month contract + Fiber optic + under 12 months tenure — represents **876 customers (12.4% of the customer base)**, churning at **70.55%**, equivalent to **₹71.63K in monthly recurring revenue at risk (~₹859K annually)**.

---

## Business Recommendations

1. **Convert month-to-month customers to annual contracts** through targeted discount offers in the first 6 months.
2. **Run a dedicated retention campaign for the 876 high-risk customers** identified above the single highest-priority action given the revenue at stake.
3. **Incentivize auto-pay enrollment** for electronic check users to reduce churn linked to manual payment behavior.
4. **Bundle Online Security and Tech Support into Fiber optic plans** to increase service stickiness.
5. **Implement a structured 90-day onboarding program** to address churn during the highest-risk tenure window.
6. **Create a senior citizen retention track** with simplified plans or dedicated support.

---

## Dashboard Preview

<img width="1159" height="652" alt="image" src="https://github.com/user-attachments/assets/c8499c48-1fc1-4d4c-9e01-aaf94c0ac712" />
<img width="1149" height="640" alt="image" src="https://github.com/user-attachments/assets/dd832f65-e80e-458e-bfb2-b184ffaab664" />
<img width="1135" height="620" alt="image" src="https://github.com/user-attachments/assets/fc96209f-3dd5-4a9c-82a0-f2fb417d6a59" />


## How to Reproduce

1. Download the dataset from [Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) and place it in `data/`
2. Run the SQL scripts in `sql/churn_sql_exploration.sql` against a MySQL 8.0+ instance to recreate the exploratory query results
3. Open `notebooks/churn_eda.ipynb` in Google Colab to run the EDA and generate visualizations
4. Open `dashboard/churn_dashboard.pbix` in Power BI Desktop to explore the interactive dashboard

---

## Author

**[Kedar Kumathekar]**
Data Analyst
 
Linkedin: https://www.linkedin.com/in/kedarkumathekar/
Email: kedarkumathekar11@gmail.com
