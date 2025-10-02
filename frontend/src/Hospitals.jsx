import { useEffect, useState } from "react";
import { motion } from "framer-motion";

import axios from "axios";

export default function Hospitals() {
  const [open, setOpen] = useState(false);
  const [selectedHospital, setSelectedHospital] = useState(null);
  const [hospitals, setHospitals] = useState([]);

  async function getHospitals() {
    const response = await axios.get(
      "http://localhost:5000/hospitals/getHospitals"
    );
    setHospitals(response.data);
  }

  useEffect(() => {
    getHospitals();
  }, []);

  const handleAdmitClick = (hospital) => {
    setSelectedHospital(hospital);
    setOpen(true);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    const form = new FormData(e.target);
    const patient = {
      name: form.get("name"),
      age: form.get("age"),
      gender: form.get("gender"),
      hospitalId: selectedHospital.hospital_id,
    };

    console.log("Admit Patient:", patient);
    const response = await axios.post(
      "http://localhost:5000/hospitals/addPatient",
      patient
    );

    console.log("response: ", response);
    setOpen(false);
  };

  return (
    <div className="min-h-screen bg-gray-50 p-8">
      <h1 className="text-3xl font-bold text-center mb-8">Hospitals</h1>

      {/* Hospitals Grid */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {hospitals &&
          hospitals?.map((hospital) => (
            <motion.div
              key={hospital.hospital_id}
              whileHover={{ scale: 1.03 }}
              whileTap={{ scale: 0.97 }}
              className="bg-white p-6 rounded-2xl shadow-lg cursor-pointer"
            >
              <h2 className="text-xl font-semibold mb-2">{hospital.name}</h2>
              <p className="text-gray-600">Capacity: {hospital.capacity}</p>
              <p className="text-gray-600">
                Available Beds: {hospital.available_beds}
              </p>
              <button
                onClick={() => handleAdmitClick(hospital)}
                className="mt-4 w-full bg-blue-600 text-white py-2 rounded-lg hover:bg-blue-700 transition"
              >
                Admit Patient
              </button>
            </motion.div>
          ))}
      </div>

      {/* Modal */}
      {open && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
          <motion.div
            initial={{ scale: 0.8, opacity: 0 }}
            animate={{ scale: 1, opacity: 1 }}
            className="bg-white rounded-2xl p-6 w-full max-w-md"
          >
            <h2 className="text-xl font-bold mb-4">
              Admit Patient to {selectedHospital?.name}
            </h2>
            <form onSubmit={handleSubmit} className="space-y-4">
              {/* Name */}
              <div>
                <label className="block mb-1 font-semibold">Patient Name</label>
                <input
                  name="name"
                  type="text"
                  placeholder="Enter patient name"
                  required
                  className="w-full border px-3 py-2 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400"
                />
              </div>

              {/* Age */}
              <div>
                <label className="block mb-1 font-semibold">Age</label>
                <input
                  name="age"
                  type="number"
                  placeholder="Enter age"
                  required
                  className="w-full border px-3 py-2 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400"
                />
              </div>

              {/* Gender */}
              <div>
                <label className="block mb-1 font-semibold">Gender</label>
                <select
                  name="gender"
                  required
                  className="w-full border px-3 py-2 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400"
                >
                  <option value="">Select gender</option>
                  <option value="Male">Male</option>
                  <option value="Female">Female</option>
                  <option value="Other">Other</option>
                </select>
              </div>

              {/* Buttons */}
              <div className="flex justify-between items-center">
                <button
                  type="button"
                  onClick={() => setOpen(false)}
                  className="px-4 py-2 rounded-lg border hover:bg-gray-100 transition"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  className="px-4 py-2 rounded-lg bg-blue-600 text-white hover:bg-blue-700 transition"
                >
                  Confirm Admission
                </button>
              </div>
            </form>
          </motion.div>
        </div>
      )}
    </div>
  );
}
