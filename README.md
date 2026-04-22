# HR Recruitment Pipeline Database System

## 📌 Overview
This project is a DBMS-based system designed to manage and track applicants through a multi-stage recruitment workflow. It simulates a real-world HR recruitment pipeline where candidates move through stages like Applied, Screening, and Interview.

---

## 🚀 Features
- Add applicants using a simple frontend form
- Store applicant data in MySQL database
- Multi-stage workflow tracking (Applied, Screening, Interview)
- Display applicant data along with current stage
- Backend API built using Node.js

---

## 🗄️ Database Design

### Tables Used:
1. Applicant  
2. Workflow_Stage  
3. Application_Stage_Tracking  

---

## 🔗 Relationships
- One Applicant can be associated with multiple stages
- Workflow_Stage defines different recruitment phases
- Application_Stage_Tracking maintains stage history for applicants

---

## ⚙️ Tech Stack
- Frontend: HTML, CSS  
- Backend: Node.js (Express)  
- Database: MySQL  

---

## 📊 ER Diagram
![ER Diagram](er_diagram.png)

---

## 🧪 Sample Query

```sql
SELECT a.name, ws.stage_name
FROM Applicant a
JOIN Application_Stage_Tracking ast 
ON a.applicant_id = ast.application_id
JOIN Workflow_Stage ws 
ON ast.stage_id = ws.stage_id;

## 👤 Author

Krish jain
