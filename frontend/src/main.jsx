import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import App from "./App.jsx";
import "./index.css";
import { BrowserRouter, Routes, Route } from "react-router-dom";
import Hospitals from "./Hospitals.jsx";
import Home from "./Home.jsx";
import CitizenLogin from "./CitizenLogin.jsx";
import Citizen from "./Citizen.jsx";

createRoot(document.getElementById("root")).render(
  <BrowserRouter>
    <Routes>
      <Route path="/" element={<Home />} />
      <Route path="/login/citizen" element={<CitizenLogin />} />
      <Route path="/citizen" element={<Citizen />} />
      <Route path="/citizen" element={<Citizen />} />

      <Route path="/hospitals" element={<Hospitals />} />
    </Routes>
  </BrowserRouter>
);
