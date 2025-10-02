import express from "express";
import { addCitizen, loginCitizen } from "../controllers/citizen.controller.js";

const citizenRouter = express.Router();

citizenRouter.post("/register", addCitizen);
citizenRouter.post("/login", loginCitizen);

export default citizenRouter;
