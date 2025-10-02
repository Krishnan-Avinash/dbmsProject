import pool from "../db.js";
import bcrypt from "bcrypt";

const addCitizen = async (req, res) => {
  try {
    // const salt = 10;
    const { name, userName, email, age, password } = req.body;
    if (!name || !userName || !email || !age || !password) {
      return res.status(500).json({ err: "All data fields required" });
    }
    const [findUser] = await pool.query(
      "SELECT EMAIL FROM CITIZEN WHERE USERNAME=(?)",
      [userName]
    );
    console.log("hi");
    console.log(findUser);
    if (findUser.length == 0) {
      bcrypt.hash(password, 10, async function (err, hash) {
        const [addUser] = await pool.query(
          "INSERT INTO CITIZEN(NAME,USERNAME,AGE,EMAIL,PASSWORD)VALUES(?,?,?,?,?)",
          [name, userName, age, email, hash]
        );
      });
      return res.status(201).json({ msg: "User registered" });
    } else {
      return res.status(500).json({ error: "USER EXISTS" });
    }
  } catch (error) {
    return res.status(500).json({ error: "Failed to add user" });
  }
};

const loginCitizen = async (req, res) => {
  try {
    const { userName, password, email } = req.body;
    if (!userName || !password || !email) {
      return res
        .status(400)
        .json({ st: false, error: "All data are required" });
    }
    const [findUser] = await pool.query(
      "SELECT * FROM CITIZEN WHERE USERNAME = ? AND EMAIL= ? ",
      [userName, email]
    );
    if (findUser.length == 0) {
      //   console.log("does not exist");
      return res.status(401).json({ st: false, error: "User does not exist" });
    }

    console.log("findUser");
    const isPasswordValid = await bcrypt.compare(
      password,
      findUser[0].password
    );

    if (isPasswordValid) {
      return res.status(200).json({
        st: true,
        msg: "User logged in successfully",
      });
    } else {
      return res.status(401).json({ st: false, error: "Invalid password" });
    }
  } catch (error) {
    console.error("Login error:", error);
    return res.status(500).json({ st: false, error: "Error in logging in" });
  }
};

export { addCitizen, loginCitizen };
