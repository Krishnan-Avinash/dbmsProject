import { useNavigate } from "react-router-dom";
import { motion } from "framer-motion";
import { User, Shield } from "lucide-react";

export default function Home() {
  const navigate = useNavigate();

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-r from-blue-500 via-indigo-500 to-purple-600 p-6">
      <motion.div
        initial={{ opacity: 0, y: 40 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.6 }}
        className="bg-white rounded-2xl shadow-2xl max-w-lg w-full p-10 text-center"
      >
        {/* Header */}
        <h1 className="text-4xl font-bold text-gray-800 mb-3">
          City Resource Management
        </h1>
        <p className="text-gray-500 mb-8">
          Manage your city resources effectively. Choose your role to continue.
        </p>

        {/* Login options */}
        <div className="grid gap-6 md:grid-cols-2">
          {/* Citizen Login */}
          <motion.button
            whileHover={{ scale: 1.05 }}
            whileTap={{ scale: 0.95 }}
            onClick={() => navigate("/login/citizen")}
            className="flex flex-col items-center justify-center bg-blue-100 hover:bg-blue-200 text-blue-800 p-6 rounded-xl shadow-md transition"
          >
            <User className="w-10 h-10 mb-2" />
            <span className="font-semibold text-lg">Citizen</span>
          </motion.button>

          {/* Officer Login */}
          <motion.button
            whileHover={{ scale: 1.05 }}
            whileTap={{ scale: 0.95 }}
            onClick={() => navigate("/login/officer")}
            className="flex flex-col items-center justify-center bg-purple-100 hover:bg-purple-200 text-purple-800 p-6 rounded-xl shadow-md transition"
          >
            <Shield className="w-10 h-10 mb-2" />
            <span className="font-semibold text-lg">Officer</span>
          </motion.button>
        </div>

        {/* Footer */}
        <p className="mt-10 text-sm text-gray-400">
          © {new Date().getFullYear()} City Resource Management. All rights
          reserved.
        </p>
      </motion.div>
    </div>
  );
}
