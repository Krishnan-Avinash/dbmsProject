import express from "express";
import {
  addPatient,
  getHospitals,
  getMaxOccupiedHospital,
  getPatients,
} from "../controllers/hospital.controller.js";

const hospitalRouter = express.Router();

hospitalRouter.get("/getHospitals", getHospitals);
hospitalRouter.get("/getMaxOccupied", getMaxOccupiedHospital);
hospitalRouter.get("/getPatients", getPatients);
hospitalRouter.post("/addPatient", addPatient);

export default hospitalRouter;
