INSERT INTO Applicant VALUES
(1,'Rahul Sharma','rahul@gmail.com','9999999999','resume1.pdf'),
(2,'Priya Singh','priya@gmail.com','8888888888','resume2.pdf');

INSERT INTO Job_Position VALUES
(1,'Software Engineer','IT','Gurgaon','6-10 LPA'),
(2,'Data Analyst','Analytics','Delhi','5-8 LPA');

INSERT INTO Application VALUES
(1,1,1,'2026-04-01','Active'),
(2,2,2,'2026-04-02','Active');

INSERT INTO Workflow_Stage VALUES
(1,'Applied',1),
(2,'Screening',2),
(3,'Interview',3),
(4,'HR Round',4),
(5,'Offer',5),
(6,'Hired',6),
(7,'Rejected',7);

INSERT INTO Application_Stage_Tracking VALUES
(1,1,1,'2026-04-01','2026-04-02','Completed','Applied'),
(2,1,2,'2026-04-03',NULL,'Pending','Screening'),
(3,2,1,'2026-04-02','2026-04-03','Completed','Applied'),
(4,2,2,'2026-04-04','2026-04-05','Rejected','Screening failed');