import { useState } from "react";
import { useNavigate } from "react-router-dom";

function App() {
  const navigate = useNavigate();
  const [activePage, setActivePage] = useState("dashboard");

  const renderPage = () => {
    switch (activePage) {
      case "resources":
        return <Resources />;
      case "hospitals":
        return <Hospitals />;
      case "patients":
        return <Patients />;
      case "transport":
        return <Transport />;
      case "complaints":
        return <Complaints />;
      default:
        return <Dashboard />;
    }
  };

  return (
    <div className="min-h-screen bg-gray-100">
      {/* Navbar */}
      <nav className="bg-blue-700 text-white px-6 py-4 flex justify-between shadow-md">
        <h1 className="font-bold text-lg">City Resource Management System</h1>
        <ul className="flex gap-6">
          <li
            className="cursor-pointer hover:underline"
            onClick={() => setActivePage("dashboard")}
          >
            Dashboard
          </li>
          <li
            className="cursor-pointer hover:underline"
            onClick={() => setActivePage("resources")}
          >
            Resources
          </li>
          <li
            className="cursor-pointer hover:underline"
            onClick={() => navigate("/hospitals")}
          >
            Hospitals
          </li>
          <li
            className="cursor-pointer hover:underline"
            onClick={() => setActivePage("patients")}
          >
            Patients
          </li>
          <li
            className="cursor-pointer hover:underline"
            onClick={() => setActivePage("transport")}
          >
            Transport
          </li>
          <li
            className="cursor-pointer hover:underline"
            onClick={() => setActivePage("complaints")}
          >
            Complaints
          </li>
        </ul>
      </nav>

      {/* Content */}
      <main className="p-6">{renderPage()}</main>
    </div>
  );
}

// --- Pages ---
function Dashboard() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-2xl font-bold mb-2">Welcome</h2>
      <p className="text-gray-700">
        This is the City Resource Management System (CRMS) frontend. Use the
        navigation bar to explore resources, hospitals, patients, transport, and
        complaints.
      </p>
    </div>
  );
}

function Resources() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-xl font-bold mb-2">Resources</h2>
      <p>Here you can view and manage water, electricity, and waste data.</p>
    </div>
  );
}

function Hospitals() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-xl font-bold mb-2">Hospitals</h2>
      <p>Hospital information and bed allocation will be shown here.</p>
    </div>
  );
}

function Patients() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-xl font-bold mb-2">Patients</h2>
      <p>Patient admission and discharge records will appear here.</p>
    </div>
  );
}

function Transport() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-xl font-bold mb-2">Transport</h2>
      <p>Bus schedules, drivers, and delay tracking will be displayed here.</p>
    </div>
  );
}

function Complaints() {
  return (
    <div className="p-4 bg-white rounded shadow">
      <h2 className="text-xl font-bold mb-2">Complaints</h2>
      <p>Citizens’ complaints and resolution tracking will be handled here.</p>
    </div>
  );
}

export default App;
