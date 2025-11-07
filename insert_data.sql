INSERT INTO patients (name, age, gender, height, weight)
VALUES 
('Aman Gupta', 29, 'Male', 1.75, 78),
('Priya Mehta', 42, 'Female', 1.6, 68),
('Ravi Singh', 36, 'Male', 1.8, 85),
('Anjali Verma', 25, 'Female', 1.65, 52);

INSERT INTO symptoms (patient_id, symptom)
VALUES 
(1, 'chest pain'),
(2, 'fever'),
(3, 'increased thirst'),
(4, 'body ache');
