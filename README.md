# Technical Test – SQL & Dashboard  
Author: **Jesselyn Mu**

---

## Overview
This repository contains two SQL queries designed for a technical test. The workflow demonstrates how to process transactional and user-level data using **BigQuery**, and then visualize the results in **Looker Studio**.

---

## Queries
1. **`query_transaction.sql`**  
   - Purpose: To analyze overall transactions and provide insights into how they relate to users.  

2. **`query_user.sql`**  
   - Purpose: To extract detailed information about the users, including demographics and behavioral metrics.  

---

## How to Run
1. **Upload Data**  
   - Start with the provided CSV files.  
   - Import them into **Google BigQuery**.  

2. **Execute Queries**  
   - Copy and paste the queries into BigQuery.  
   - Make sure the `FROM` clause uses the correct project, dataset, and table format:  

     ```
     project_id.dataset_name.table_name
     ```

     Example (adjust according to your environment):  
     ```
     abstract-block-385512.mandiri_sekuritas.users_data
     ```

     - `abstract-block-385512` → your **project ID**  
     - `mandiri_sekuritas` → your **dataset name**  
     - `users_data` → your **table name**  

3. **Save Results**  
   - Once the queries are executed, **save the results as a new BigQuery table**.  

4. **Connect to Looker Studio**  
   - Use the saved BigQuery tables as your data source in Looker Studio.  
   - Build visualizations and dashboards based on the output tables.  

---

## Thank You
Thank you for reviewing my submission.  
Prepared by **Jesselyn Mu**.