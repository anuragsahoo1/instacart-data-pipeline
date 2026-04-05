# 🛒 Instacart Customer Behavior Analytics Pipeline

## 📌 Overview
This project is an end-to-end analytics engineering pipeline built to analyze customer ordering behavior using the Instacart dataset. It demonstrates modern data stack practices including data ingestion, transformation, orchestration, and visualization.

---

## 🧱 Architecture
AWS S3 → Snowflake (RAW) → dbt (STAGING + MART) → Airflow → Tableau Dashboard
---

## ⚙️ Tech Stack

- **Cloud Storage:** AWS S3  
- **Data Warehouse:** Snowflake  
- **Transformation:** dbt  
- **Orchestration:** Apache Airflow (Docker)  
- **Visualization:** Tableau (Public)  
- **Language:** SQL  

---

## 🚀 Key Features

- 🔄 Built an **ELT pipeline** using Snowflake and dbt  
- 🧹 Implemented **data cleaning & transformation layers** (staging + marts)  
- ⭐ Designed **star schema models** for analytics (fact & dimension tables)  
- ✅ Added **data quality tests** (not null, unique, relationships)  
- ⏱️ Automated workflows using **Airflow DAGs**  
- 📊 Developed **interactive dashboards** for business insights  

---

## 📊 Dashboard Insights

- Customer ordering patterns by **day and hour**
- **Reorder rate** (customer retention)
- **Average basket size**
- **Top products** by demand
- Peak shopping hours using **heatmap visualization**

🔗 **Live Dashboard:**  
👉 https://public.tableau.com/views/YOUR_DASHBOARD_LINK

---

## 🗂️ Project Structure

instacart-data-pipeline/
│
├── dbt_project/
│   ├── models/
│   │   ├── staging/
│   │   └── marts/
│   ├── tests/
│   └── dbt_project.yml
│
├── airflow/
│   └── dags/
│       └── instacart_pipeline.py
│
├── docker-compose.yml

---

## 🔄 Data Pipeline Flow

1. Raw CSV data stored in **AWS S3**
2. Data loaded into **Snowflake RAW layer**
3. **dbt transforms** data into:
   - Staging layer (cleaned)
   - Mart layer (business-ready)
4. **Airflow DAG** runs dbt models daily
5. Tableau connects to Snowflake for visualization

---

## 📈 Example Metrics

- Total Orders  
- Total Customers  
- Reorder Rate (%)  
- Average Basket Size  
- Orders by Day & Hour  

---

## ▶️ How to Run (Local Setup)

### 1. Clone Repo
```bash
git clone https://github.com/anuragsahoo1/instacart-data-pipeline.git
cd instacart-data-pipeline
