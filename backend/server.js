import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import pool from "./db.js";
import hospitalRouter from "./routes/hospital.route.js";
import citizenRouter from "./routes/citizen.route.js";

dotenv.config();

const app = express();
// app.use(cors());
app.use(cors({ origin: "http://localhost:5173", credentials: true }));

app.use(express.json());

app.use("/hospitals", hospitalRouter);

app.use("/citizen", citizenRouter);

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
