import pool from "../db.js";

const getHospitals = async (req, res) => {
  try {
    const [rows] = await pool.query("SELECT * FROM hospitals");
    // console.log(rows);
    return res.json(rows);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

const getMaxOccupiedHospital = async (req, res) => {
  try {
    const [rows] = await pool.query(
      "SELECT NAME AS HOSPITAL_NAME,CAPACITY,OCCUPIED_BEDS,ROUND((occupied_beds / capacity) * 100, 2) AS OCCUPANCY_PERCENT FROM HOSPITALS ORDER BY(OCCUPANCY_PERCENT) DESC LIMIT 1"
    );
    console.log(rows);
    return res.json(rows);
  } catch (error) {
    return res.status(500).json({ error: err.message });
  }
};

const getPatients = async (req, res) => {
  try {
    const [rows] = await pool.query("SELECT * FROM PATIENTS");
    return res.json(rows);
  } catch (error) {
    return res.status(500).json({ error: err.message });
  }
};

const addPatient = async (req, res) => {
  console.log(req.body);
  const date = new Date();
  const formattedDate = date.toISOString().split("T")[0];
  try {
    const { name, age, gender, hospitalId } = req.body;
    if (!name || !age || !gender || !hospitalId) {
      return res.json({ error: "All fields required" });
    }
    console.log("hehe");
    const [result] = await pool.query(
      "INSERT INTO PATIENTS(NAME,AGE,GENDER,HOSPITAL_ID,ADMISSION_DATE) VALUES(?, ?, ?, ?,?)",
      [name, age, gender, hospitalId, formattedDate]
    );
    console.log(result);
    return res.status(201).json({ message: "Patient added successfully" });
  } catch (err) {
    return res.status(500).json({ error: "Failed to add patient" });
  }
};

//POST OPERATION TO ADD PATIENT

export { getHospitals, getMaxOccupiedHospital, getPatients, addPatient };
