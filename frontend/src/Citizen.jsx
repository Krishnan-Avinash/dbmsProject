import { motion } from "framer-motion";
import { Building2, BusFront, LogOut } from "lucide-react";
import { useNavigate } from "react-router-dom";

export default function Citizen() {
  const navigate = useNavigate();

  const handleLogout = () => {
    // Clear auth state or token here
    navigate("/"); // Redirect back to landing/login
  };

  const options = [
    {
      title: "Hospitals",
      description: "View nearby hospitals, availability, and resources.",
      icon: <Building2 className="w-10 h-10 text-blue-600" />,
      action: () => navigate("/hospitals"),
    },
    {
      title: "Buses",
      description: "Check bus schedules, availability, and book seats.",
      icon: <BusFront className="w-10 h-10 text-green-600" />,
      action: () => navigate("/buses"),
    },
    // Add more options here later
  ];

  return (
    <div className="min-h-screen bg-gradient-to-r from-blue-500 to-purple-600 p-8">
      {/* Header */}
      <div className="flex justify-between items-center mb-10">
        <h1 className="text-3xl font-bold text-white">Citizen Dashboard</h1>
        <motion.button
          whileHover={{ scale: 1.05 }}
          whileTap={{ scale: 0.95 }}
          onClick={handleLogout}
          className="flex items-center gap-2 bg-red-500 text-white px-4 py-2 rounded-lg shadow-md hover:bg-red-600 transition"
        >
          <LogOut className="w-5 h-5" /> Logout
        </motion.button>
      </div>

      {/* Options Grid */}
      <div className="grid md:grid-cols-2 gap-8">
        {options.map((opt, index) => (
          <motion.div
            key={index}
            whileHover={{ scale: 1.03 }}
            whileTap={{ scale: 0.97 }}
            className="bg-white rounded-2xl shadow-lg p-6 cursor-pointer"
            onClick={opt.action}
          >
            <div className="flex items-center gap-4 mb-4">
              {opt.icon}
              <h2 className="text-xl font-semibold text-gray-800">
                {opt.title}
              </h2>
            </div>
            <p className="text-gray-600">{opt.description}</p>
          </motion.div>
        ))}
      </div>
    </div>
  );
}
