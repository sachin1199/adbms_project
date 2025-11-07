import express from "express";
import mysql from "mysql2";
import dotenv from "dotenv";
import cors from "cors";

dotenv.config();
const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static("public"));

const db = mysql.createConnection({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
});

db.connect((err) => {
  if (err) {
    console.error(" Database connection failed:", err);
  } else {
    console.log(" Connected to MySQL Database");
  }
});

// Get health data for all patients (dashboard main view)
app.get("/api/health", (req, res) => {
  const query = "SELECT * FROM patient_health_summary";
  db.query(query, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

// Add a new symptom (trigger will auto-add diagnosis)
app.post("/api/symptom", (req, res) => {
  const { patient_id, symptom } = req.body;

  console.log(`🩺 New symptom added: Patient ${patient_id} → ${symptom}`);

  const query = "INSERT INTO symptoms (patient_id, symptom) VALUES (?, ?)";
  db.query(query, [patient_id, symptom], (err) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ message: "Symptom added successfully" });
  });
});

// route for full patient history
app.get("/api/history/:id", (req, res) => {
  const patientId = req.params.id;

  const query = `
    SELECT 
      s.symptom, 
      s.report_date,
      d.disease_risk, 
      d.diagnosis_date
    FROM symptoms s
    JOIN diagnosis d ON s.patient_id = d.patient_id
    WHERE s.patient_id = ?
    ORDER BY s.report_date DESC;
  `;

  db.query(query, [patientId], (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

// Server start
app.listen(process.env.PORT, () => {
  console.log(`🚀 Server running on http://localhost:${process.env.PORT}`);
});
