USE hospital_db;

DELIMITER $$

CREATE TRIGGER disease_risk_trigger
AFTER INSERT ON symptoms
FOR EACH ROW
BEGIN
  DECLARE risk VARCHAR(100);

  IF LOWER(NEW.symptom) IN ('frequent urination', 'increased thirst', 'fatigue') THEN
    SET risk = 'Possible Diabetes Risk';
  ELSEIF LOWER(NEW.symptom) IN ('chest pain', 'shortness of breath', 'irregular heartbeat') THEN
    SET risk = 'Possible Heart Issue';
  ELSEIF LOWER(NEW.symptom) IN ('fever', 'chills', 'body ache') THEN
    SET risk = 'Possible Viral Infection';
  ELSE
    SET risk = 'General Checkup Recommended';
  END IF;

  INSERT INTO diagnosis (patient_id, disease_risk)
  VALUES (NEW.patient_id, risk);
END$$

DELIMITER ;
