-- Create core tables with timestamps

CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  height FLOAT,
  weight FLOAT
);

CREATE TABLE symptoms (
  symptom_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT,
  symptom VARCHAR(100),
  report_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

CREATE TABLE diagnosis (
  diagnosis_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT,
  disease_risk VARCHAR(100),
  diagnosis_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
--INSERT INTO patients (name, age, gender, height, weight)
--VALUES ('Amit Sharma', 35, 'Male', 175.5, 72.3);
