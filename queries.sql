-- Current stage (latest active stage)
SELECT a.name, ws.stage_name
FROM Applicant a
JOIN Application ap ON a.applicant_id = ap.applicant_id
JOIN Application_Stage_Tracking ast ON ap.application_id = ast.application_id
JOIN Workflow_Stage ws ON ast.stage_id = ws.stage_id
WHERE ast.end_date IS NULL;

-- Candidates per stage
SELECT ws.stage_name, COUNT(*) AS total
FROM Application_Stage_Tracking ast
JOIN Workflow_Stage ws ON ast.stage_id = ws.stage_id
GROUP BY ws.stage_name;

-- Applicants with job titles
SELECT a.name, j.title
FROM Applicant a
JOIN Application ap ON a.applicant_id = ap.applicant_id
JOIN Job_Position j ON ap.job_id = j.job_id;

-- Rejected candidates
SELECT a.name
FROM Applicant a
JOIN Application ap ON a.applicant_id = ap.applicant_id
JOIN Application_Stage_Tracking ast ON ap.application_id = ast.application_id
WHERE ast.status = 'Rejected';

-- Avg time spent per stage (days)
SELECT ws.stage_name,
       AVG(DATEDIFF(end_date, start_date)) AS avg_days
FROM Application_Stage_Tracking ast
JOIN Workflow_Stage ws ON ast.stage_id = ws.stage_id
WHERE end_date IS NOT NULL
GROUP BY ws.stage_name;