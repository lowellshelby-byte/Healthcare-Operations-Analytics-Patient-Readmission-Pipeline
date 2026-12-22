# Healthcare Operations Analytics: Patient Readmission Pipeline

An end-to-end pipeline developed to uncover clinical and demographic factors behind diabetic patient readmissions. This project integrates Excel for initial data exploration, an SQL database framework for multi-stream data aggregation, a Python (Pandas) script for clinical features, and an interactive Tableau dashboard to deliver insights.

**[View the Interactive Tableau Dashboard Here](https://public.tableau.com/views/ReadmissionsAnalysis_Tableau/PatientReadmission?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

---

## Executive Summary
This project analyzes a dataset of over 100,000 clinical encounters to identify the core factors driving 30-day readmissions of diabetic patients. 

By putting together data cleaning, and visuals, this pipeline equips healthcare stakeholders with the data necessary to:
* Identify high-risk patient demographics (e.g., specific age brackets and diagnostic combinations).
* Track institutional benchmarks for average length of stay and readmission frequencies.
* Target clinical intervention strategies to minimize readmissions.

---

## Data Pipeline Architecture

```text
1. Initial Data Exploration (Excel)
Performed data profiling, checked for missing rows, and built pivot tables for early profiling.

2. Extraction and Aggregation (SQL)
Consolidated diagnosis streams and calculated system-wide readmission benchmarks

3. Clinical Feature Engineering (Python) 
Engineered features mapping raw ICD-9 clinical codes and mapped clinical outliers.
       
4. Executive Presentation (Tableau)
Synthesized data into an interactive dashboard for hospital administrators to target at-risk groups.


├── README.md                          <- Project overview and pipeline architecture.
├── Readmission Analysis_Excel.xlsx    <- Initial explored dataset & pivot table prototypes.
├── Readmission Analysis_SQL.sql       <- SQL queries for data aggregation.
├── Readmission Analysis_Python.ipynb  <- Python (Pandas) notebook for ICD-9 mapping & EDA.
└── Readmission Analysis_Tableau.twb   <- Tableau workbook file.
```
