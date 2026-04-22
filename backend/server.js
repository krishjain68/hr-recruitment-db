const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "YOUR_PASSWORD",
    database: "hr_db"
});

db.connect(err => {
    if (err) throw err;
    console.log("MySQL Connected...");
});

// Add applicant + stage tracking
app.post('/add', (req, res) => {
    const { name, email, stage } = req.body;

    const insertApplicant = "INSERT INTO Applicant (name, email) VALUES (?, ?)";

    db.query(insertApplicant, [name, email], (err, result) => {
        if (err) throw err;

        const applicantId = result.insertId;

        const insertTracking = `
            INSERT INTO Application_Stage_Tracking
            (application_id, stage_id, start_date, status)
            VALUES (?, ?, CURDATE(), 'Active')
        `;

        db.query(insertTracking, [applicantId, stage], (err2) => {
            if (err2) throw err2;
            res.send("Added with stage");
        });
    });
});

// Fetch data with stage
app.get('/data', (req, res) => {
    const sql = `
        SELECT a.name, a.email, ws.stage_name
        FROM Applicant a
        JOIN Application_Stage_Tracking ast 
            ON a.applicant_id = ast.application_id
        JOIN Workflow_Stage ws 
            ON ast.stage_id = ws.stage_id
    `;

    db.query(sql, (err, result) => {
        if (err) throw err;
        res.json(result);
    });
});

app.listen(3000, () => console.log("Server running on port 3000"));