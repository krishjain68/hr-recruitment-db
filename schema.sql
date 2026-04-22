CREATE TABLE Applicant (
    applicant_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    resume_link TEXT
);

CREATE TABLE Job_Position (
    job_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    location VARCHAR(50),
    salary_range VARCHAR(50)
);

CREATE TABLE Application (
    application_id INT PRIMARY KEY,
    applicant_id INT,
    job_id INT,
    applied_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (applicant_id) REFERENCES Applicant(applicant_id),
    FOREIGN KEY (job_id) REFERENCES Job_Position(job_id)
);

CREATE TABLE Workflow_Stage (
    stage_id INT PRIMARY KEY,
    stage_name VARCHAR(50),
    stage_order INT
);

-- ⭐ Core table for multi-stage workflow
CREATE TABLE Application_Stage_Tracking (
    tracking_id INT PRIMARY KEY,
    application_id INT,
    stage_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    remarks TEXT,
    FOREIGN KEY (application_id) REFERENCES Application(application_id),
    FOREIGN KEY (stage_id) REFERENCES Workflow_Stage(stage_id)
);