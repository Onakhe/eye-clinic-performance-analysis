# Eye Clinic Performance & Patient Insights

### A Healthcare Analytics Project | Excel · SQL · Power BI

## 1. Project Overview

How efficiently is an eye clinic delivering its services? Where are operational bottlenecks occurring? What patterns can be observed in patient visits, waiting times, service utilisation and patient satisfaction?

This project investigates these questions through an end-to-end analysis of synthetic eye clinic operational data using Microsoft Excel, Google BigQuery (SQL) and Microsoft Power BI.

The analysis moves beyond basic reporting to examine data quality, evaluate operational performance, identify patterns and translate findings into actionable areas for further investigation.

## 2. Business Questions

The project explores several operational questions:

- How does patient workload vary across clinic locations and over time?
- Are patients experiencing prolonged waiting times?
- Which services contribute most to clinic activity and illustrative revenue?
- How frequently do patients return within the observation period?
- How does patient satisfaction vary across clinic locations?
- Which operational patterns warrant further investigation?

## 3. Dataset Overview

The dataset contains **3,200 synthetic visit records representing 1,286 unique patients** across three fictional eye clinic locations during 2025.

| Attribute | Description |
|---|---|
| Records | 3,200 visits |
| Unique patients | 1,286 |
| Clinic locations | 3 fictional clinics |
| Observation period | January–December 2025 |
| Variables | 15 |
| Data type | Synthetic |

Variables cover patient demographics, visit dates, clinic locations, services, diagnosis categories, waiting times, consultation durations, illustrative revenue, payment methods, referrals and patient satisfaction.

Data quality assessment included checks for missing values, duplicate visit identifiers, invalid demographic values, negative operational measurements and out-of-range satisfaction scores.

**Data limitation:** The dataset is entirely synthetic and contains no real patient records. It does not represent the actual performance or finances of any healthcare facility. All findings and financial figures are illustrative.

## 4. Analytical Approach and Tools

Three complementary tools were used to investigate and communicate the data.

**Microsoft Excel — Exploratory Analysis and Dashboard Development**
- Data validation and quality assessment.
- KPI development and executive summary.
- PivotTables and PivotCharts for operational analysis.
- Interactive dashboard with clinic and gender slicers and a date timeline.
- PDF dashboard export.

**Google BigQuery — SQL Analysis**

Developed nine SQL queries covering data quality, monthly performance, clinic comparisons, service revenue contribution, new versus follow-up visits, waiting-time performance, patient return patterns, age-band service utilisation and unusually long waiting times.

Techniques included aggregation, conditional logic, common table expressions, window functions, date formatting, safe division and approximate percentile calculations.

**Microsoft Power BI — Interactive Visualisation**

Developed an interactive report to communicate clinic performance indicators and explore operational patterns through visual analysis.

## 5. Key Findings

The analysis revealed several notable patterns:

**Clinic workload:** Central Eye Clinic recorded the highest activity, with 1,497 visits (46.8% of all visits), followed by Northside with 1,002 and Riverside with 701.

**Waiting-time performance:** Average waiting time was 36.48 minutes, while only 33.5% of visits had waiting times of 30 minutes or less.

**Clinic comparison:** Central recorded the highest average waiting time (40.2 minutes), compared with Northside (31.8 minutes) and Riverside (35.3 minutes).

**Patient satisfaction:** Northside recorded the highest average satisfaction score (4.46/5), followed by Riverside (4.43/5) and Central (4.33/5).

**Patient return frequency:** Most patients (56.8%) had between two and three recorded visits. A further 24.4% had one visit, while 18.7% had four or more visits.

**Service revenue contribution:** Comprehensive Eye Exam generated the highest illustrative revenue among the services analysed.

These findings are descriptive. They identify patterns in the dataset but do not establish causation.

## 6. Operational Implications

The findings highlight areas where further operational investigation could be valuable:

- **Waiting-time management:** Differences across clinic locations could prompt an examination of patient flow, staffing and appointment scheduling.
- **Service planning:** Service utilisation and revenue patterns could inform discussions about resource allocation.
- **Patient experience:** Differences in satisfaction scores could guide further investigation into factors influencing patient experience.
- **Workload monitoring:** Monthly and clinic-level activity patterns could support capacity planning.

These are potential applications of the analysis, not proven interventions or measured improvements.
## Power BI Dashboard Previews

### Dashboard Overview

![Power BI Dashboard Overview](powerbi_dashboard_overview.png.png)

### Dashboard Details

![Power BI Dashboard Details](powerbi_dashboard_details.png.png)
## 7. Project Deliverables

| File | Description |
|---|---|
| `Eye_Clinic_Excel_Analysis.xlsx` | Excel workbook containing the dataset, executive summary, PivotTable analysis and interactive dashboard |
| `Eye_Clinic_Excel_Analysis_Dashboard.pdf` | PDF export of the Excel dashboard |
| `SQL/eye_clinic_analysis.sql` | Nine SQL queries developed in Google BigQuery |
| `Eye_Clinic_PowerBI_Analysis.pbix` | Interactive Power BI report |

## 8. Skills Demonstrated

- **Data analysis:** Exploratory analysis, data validation, descriptive statistics and comparative analysis.
- **SQL:** Query development, aggregation, CTEs, window functions and data quality assessment.
- **Excel:** PivotTables, PivotCharts, KPI development and interactive dashboards.
- **Power BI:** Data visualisation, report development and interactive reporting.
- **Healthcare analytics:** Operational performance measurement, patient flow analysis, service utilisation and patient satisfaction assessment.

## 9. Conclusion

This project demonstrates how Excel, SQL and Power BI can be combined to transform raw healthcare operational data into meaningful performance indicators, comparative insights and interactive reports.

It also highlights the importance of analytical judgement: producing useful insights requires not only technical skills, but also an understanding of the context, limitations and appropriate interpretation of data.

---

**Project classification:** Personal data analytics portfolio project  
**Data classification:** Fully synthetic  
**Tools:** Microsoft Excel | Google BigQuery (SQL) | Microsoft Power BI
