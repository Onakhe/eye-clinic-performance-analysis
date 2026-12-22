-- EYE CLINIC PERFORMANCE & PATIENT INSIGHTS

-- 1. DATA QUALITY: row count, duplicate visit IDs, nulls, invalid ranges
SELECT
COUNT(*) AS total_rows,
COUNT(DISTINCT Visit_ID) AS unique_visit_id,
COUNTIF(Visit_ID IS NULL) AS null_visit_id,
COUNTIF(Patient_ID IS NULL) AS null_patient_id,
COUNTIF(Visit_Date IS NULL) AS null_visit_date,
COUNTIF(Age IS NULL OR Age NOT BETWEEN 0 AND 110) AS invalid_age,
COUNTIF(Gender IS NULL OR Gender NOT IN ('Male', 'Female', 'Prefer not to say')) AS invalid_gender,
COUNTIF(Wait_Time_Min IS NULL OR Wait_Time_Min < 0) AS invalid_wait_time,
COUNTIF(Consultation_Duration_Min IS NULL OR Consultation_Duration_Min < 0) AS invalid_consultation_duration,
COUNTIF(Revenue_NGN IS NULL OR Revenue_NGN < 0) AS invalid_revenue,
COUNTIF(Satisfaction_Score IS NULL OR Satisfaction_Score NOT BETWEEN 1 AND 5) AS invalid_satisfaction
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`;


-- 2. MONTHLY OPERATING PERFORMANCE 
SELECT
FORMAT_DATE ('%Y-%m', SAFE_CAST(Visit_Date AS DATE)) AS visit_month,
COUNT (DISTINCT Patient_ID) AS unique_patients,
ROUND (AVG(Wait_Time_Min), 1) AS avg_wait_min,
ROUND (AVG(Consultation_Duration_Min), 1) AS avg_consult_min,
ROUND (AVG(Satisfaction_Score), 2) AS avg_satisfaction,
ROUND (SUM(Revenue_NGN), 2) AS total_revenue_ngn
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY visit_month
ORDER BY visit_month;



-- 3. CLINIC COMPARISON: workload, waiting time and satisfaction
SELECT Clinic,
COUNT (*) AS patient_visits,
ROUND (AVG(Wait_Time_Min), 1) AS avg_wait_min,
ROUND (APPROX_QUANTILES(Wait_Time_Min, 100)[OFFSET(50)], 2) AS median_wait_time,
ROUND (AVG(Consultation_Duration_Min), 1) AS avg_consultation_time,
ROUND (AVG(Satisfaction_Score), 2) AS avg_satisfaction,
SUM (Revenue_NGN) AS total_revenue_ngn
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY Clinic
ORDER BY patient_visits DESC;


-- 4. SERVICE MIX AND REVENUE CONTRIBUTION
SELECT
Service,
COUNT(*) AS visits,
SUM(Revenue_NGN) AS revenue_ngn,
ROUND(SAFE_DIVIDE(SUM(Revenue_NGN),
    SUM(SUM(Revenue_NGN)) OVER()) * 100, 1) AS revenue_share_pct,
ROUND(AVG(Wait_Time_Min), 1) AS avg_wait_min
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY Service
ORDER BY revenue_ngn DESC;


-- 5. NEW VS FOLLOW UP VISITS
SELECT
Visit_Type,
COUNT(*) AS visits,
ROUND (AVG(Wait_Time_Min), 1) AS avg_wait_min,
ROUND (AVG(Consultation_Duration_Min), 1) AS avg_consult_min,
ROUND (AVG(Revenue_NGN), 0) AS avg_revenue_per_visit
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY Visit_Type;

-- 6. WAIT-TIME SERVICE LEVEL: proportion waiting no more than 30 minutes
SELECT
Clinic,
COUNT (*) AS visits,
ROUND (SAFE_DIVIDE(COUNTIF(Wait_Time_Min <= 30), COUNT(*))*100, 1) AS pct_within_30_min
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY Clinic
ORDER BY pct_within_30_min DESC;

-- 7. PATIENT RETURN PATTERN (visit frequency in the observed dataset)
WITH patient_visits AS (
  SELECT Patient_ID, COUNT(*) AS visit_count
  FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
  GROUP BY Patient_ID
)
SELECT
  CASE
    WHEN visit_count = 1 THEN '1 visit'
    WHEN visit_count BETWEEN 2 AND 3 THEN '2-3 visits'
    ELSE '4+ visits'
  END AS visit_frequency_group,
  COUNT(*) AS patients,
  ROUND(100 * SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER()), 1) AS patient_share_pct
FROM patient_visits
GROUP BY visit_frequency_group
ORDER BY patients DESC;


-- 8. AGE-BAND SERVICE MIX (descriptive, not diagnostic inference)
SELECT
  CASE
    WHEN Age < 18 THEN 'Under 18'
    WHEN Age < 40 THEN '18-39'
    WHEN Age < 60 THEN '40-59'
    ELSE '60+'
  END AS age_band,
  Service,
  COUNT(*) AS visits
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
GROUP BY age_band, Service
ORDER BY age_band, visits DESC;


-- 9. OUTLIER REVIEW: unusually long waits for operational investigation
SELECT Visit_ID, Visit_Date, Clinic, Service, Wait_Time_Min, Satisfaction_Score
FROM `chrome-sphere-482013-j8.eye_clinic.eye_clinic_visits`
WHERE Wait_Time_Min >= 60
ORDER BY Wait_Time_Min DESC
LIMIT 100;
