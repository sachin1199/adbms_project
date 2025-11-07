-- Combines patient info, BMI, and latest health risk

CREATE VIEW patient_health_summary AS
SELECT 
  p.patient_id,
  p.name,
  p.age,
  p.gender,
  ROUND(p.weight / (p.height * p.height), 2) AS bmi_value,
  CASE
    WHEN (p.weight / (p.height * p.height)) < 18.5 THEN 'Underweight'
    WHEN (p.weight / (p.height * p.height)) BETWEEN 18.5 AND 24.9 THEN 'Healthy'
    WHEN (p.weight / (p.height * p.height)) BETWEEN 25 AND 29.9 THEN 'Overweight'
    ELSE 'Obese'
  END AS bmi_category,
  (SELECT disease_risk 
   FROM diagnosis 
   WHERE diagnosis.patient_id = p.patient_id 
   ORDER BY diagnosis_date DESC 
   LIMIT 1) AS latest_risk
FROM patients p;
