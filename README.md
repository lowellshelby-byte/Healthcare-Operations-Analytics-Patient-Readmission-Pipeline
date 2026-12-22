# Healthcare Operations Analytics: Patient Readmission Pipeline

An end-to-end pipeline developed to uncover clinical and demographic factors behind diabetic patient readmissions. This project integrates Excel for initial data exploration, an SQL database framework for multi-stream data aggregation, a Python (Pandas) script for clinical features, and an interactive Tableau dashboard to deliver insights.

**[View the Interactive Tableau Dashboard Here](https://public.tableau.com/views/ReadmissionsAnalysis_Tableau/PatientReadmission?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

[![Tableau dashboard: readmissions by age, diagnoses vs emergencies, meds and lab procedures](images/tableau_dashboard.png)](https://public.tableau.com/views/ReadmissionsAnalysis_Tableau/PatientReadmission)

---

## Executive Summary
This project analyzes a dataset of over 100,000 clinical encounters to identify the core factors driving 30-day readmissions of diabetic patients. 

By putting together data cleaning, and visuals, this pipeline equips healthcare stakeholders with the data necessary to:
* Identify high-risk patient demographics (e.g., specific age brackets and diagnostic combinations).
* Track institutional benchmarks for average length of stay and readmission frequencies.
* Target clinical intervention strategies to minimize readmissions.

---
## Key Findings

Based on 101,766 inpatient encounters (71,518 unique patients). "Readmitted" means the patient returned within 30 days. Overall, **11.2%** of encounters were readmitted within 30 days, and 46.1% were readmitted at some point.

| Factor | Lower-risk group | Higher-risk group |
|---|---|---|
| Prior inpatient visits (preceding year) | 0 visits: **8.4%** | 3+ visits: **25.7%** |
| Prior emergency visits (preceding year) | 0 visits: **10.5%** | 3 visits: **20.3%** |
| Length of stay | 1-3 days: **9.7%** | 8-14 days: **13.4%** |
| Insulin | Not prescribed: **10.0%** | Dose lowered: **13.9%** |
| Age group | 50-60: **9.7%** | 80-90: **12.1%** |

**Takeaway:** prior hospital use is the strongest signal. Patients with 3 or more inpatient visits in the preceding year were readmitted at about 3x the rate of patients with none, so care-management outreach is best targeted at frequent returners, ahead of any age group.

*Notes: rates are per encounter, so a patient with several encounters appears more than once. These are associations in the data, not proof of cause.*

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
