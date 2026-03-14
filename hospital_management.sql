create database exam;

-- creating tables 


-- patients 
CREATE TABLE Patients(
patient_id INT PRIMARY KEY,
name VARCHAR(50),
dob DATE,
gender VARCHAR(10),
phone_number VARCHAR(15),
email VARCHAR(50),
address VARCHAR(100),
registration_date DATE
);

-- doctors
CREATE TABLE Doctors(
doctor_id INT PRIMARY KEY,
name VARCHAR(50),
specialization VARCHAR(50),
phone_number VARCHAR(15),
email VARCHAR(50),
available_days VARCHAR(50),
consultation_fee INT
);

-- appointments
CREATE TABLE Appointments(
appointment_id INT PRIMARY KEY,
patient_id INT,
doctor_id INT,
appointment_date DATE,
status VARCHAR(20),
FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id)
);

-- medical_records
CREATE TABLE Medical_Records(
record_id INT PRIMARY KEY,
patient_id INT,
doctor_id INT,
diagnosis VARCHAR(100),
prescription VARCHAR(100),
treatment_date DATE,
FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id)
);

-- billing
CREATE TABLE Billing(
invoice_id INT PRIMARY KEY,
patient_id INT,
appointment_id INT,
amount INT,
payment_status VARCHAR(20),
payment_date DATE,
FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
FOREIGN KEY(appointment_id) REFERENCES Appointments(appointment_id)
);

-- departments
CREATE TABLE Departments(
department_id INT PRIMARY KEY,
department_name VARCHAR(50)
);

-- doctor_departments
CREATE TABLE Doctor_Department(
doctor_id INT,
department_id INT,
FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id),
FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

-- INSERTING VALUES
INSERT INTO Patients VALUES
(1,'Ahmed Khan','1998-05-12','Male','9876543210','ahmed@gmail.com','Surat','2024-01-10'),
(2,'Ali Sheikh','1995-07-21','Male','9876500000','ali@gmail.com','Mumbai','2024-02-15'),
(3,'Sara Ali','2000-09-10','Female','9123456780','sara@gmail.com','Delhi','2023-12-20'),
(4,'Fatima Noor','1999-11-30','Female','9012345678','fatima@gmail.com','Ahmedabad','2024-03-01'),
(5,'Omar Khan','1997-03-18','Male',NULL,'omar@gmail.com','Pune','2024-04-11'),
(6,'Zara Sheikh','2001-08-05','Female','9988776655','zara@gmail.com','Jaipur','2023-11-15');

INSERT INTO Doctors VALUES
(1,'Dr. Sharma','Cardiology','9991112222','sharma@hospital.com','Mon Wed Fri',1500),
(2,'Dr. Mehta','Neurology','9993334444','mehta@hospital.com','Tue Thu',1800),
(3,'Dr. Khan','Dermatology','9995556666','khan@hospital.com','Mon Tue',1200),
(4,'Dr. Patel','Orthopedics','9997778888','patel@hospital.com','Wed Sat',1000),
(5,'Dr. Roy','Cardiology','9992223333','roy@hospital.com','Mon Fri',2000);

INSERT INTO Departments VALUES
(1,'Cardiology'),
(2,'Neurology'),
(3,'Dermatology'),
(4,'Orthopedics');

INSERT INTO Doctor_Department VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,1);

INSERT INTO Appointments VALUES
(1,1,1,'2024-02-10','Completed'),
(2,2,2,'2024-02-15','Scheduled'),
(3,3,3,'2024-03-01','Completed'),
(4,4,4,'2024-03-12','Cancelled'),
(5,5,1,'2024-03-20','Completed'),
(6,6,2,'2024-04-01','Scheduled'),
(7,1,3,'2024-04-10','Completed');

INSERT INTO Medical_Records VALUES
(1,1,1,'Heart Pain','Medicine A','2024-02-10'),
(2,3,3,'Skin Allergy','Cream B','2024-03-01'),
(3,5,1,'Chest Pain','Medicine C','2024-03-20'),
(4,1,3,'Skin Infection','Medicine D','2024-04-10'),
(5,2,2,'Migraine','Medicine E','2024-02-15');

INSERT INTO Billing VALUES
(1,1,1,1500,'Paid','2024-02-10'),
(2,3,3,1200,'Paid','2024-03-01'),
(3,5,5,1500,'Pending',NULL),
(4,1,7,1200,'Paid','2024-04-10'),
(5,2,2,1800,'Cancelled',NULL);


-- 1). IMPLEMENTING CRUD OPERATION 

-- . Insert new patients, doctors, and appointments into the database.
INSERT INTO Patients VALUES
(7,'Imran Khan','1996-06-06','Male','9000000000','imran@gmail.com','Delhi','2024-05-01');

-- Update patient details when they change addresses.
UPDATE Patients
SET address='Hyderabad'
WHERE patient_id=1;

-- Delete cancelled appointments older than 6 months.
DELETE FROM Appointments
WHERE status='Cancelled'
AND appointment_date < CURDATE() - INTERVAL 6 MONTH;

-- 2). using SQL clauses 

-- Find all patients registered in the last year.
SELECT *
FROM Patients
WHERE YEAR(registration_date)=YEAR(CURDATE())-1;

-- Get the top 5 highest-paying patients.
SELECT patient_id,SUM(amount) total_paid
FROM Billing
GROUP BY patient_id
ORDER BY total_paid DESC
LIMIT 5;

-- Retrieve doctors who charge more than ₹1,000.
SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

-- 3). applying SQL operators 

-- Find appointments where status = 'Scheduled' AND doctor_id = 3.
SELECT *
FROM Appointments
WHERE status='Scheduled'
AND doctor_id=3;

-- Retrieve doctors who specialize in Cardiology OR Neurology.
SELECT *
FROM Doctors
WHERE specialization='Cardiology'
OR specialization='Neurology';

-- Get patients who have NOT visited in the past year.
SELECT *
FROM Patients
WHERE patient_id NOT IN
(
SELECT patient_id
FROM Appointments
WHERE appointment_date >= CURDATE() - INTERVAL 1 YEAR
);

-- 4). SORTING and GROUPING 

-- List all doctors sorted by specialization.
SELECT *
FROM Doctors
ORDER BY specialization;

-- Display the number of patients assigned to each doctor.
SELECT doctor_id,COUNT(patient_id) total_patients
FROM Appointments
GROUP BY doctor_id;

-- Show total revenue generated per department.
SELECT d.department_name,
SUM(b.amount) revenue
FROM Billing b
JOIN Appointments a ON b.appointment_id=a.appointment_id
JOIN Doctors doc ON a.doctor_id=doc.doctor_id
JOIN Doctor_Department dd ON doc.doctor_id=dd.doctor_id
JOIN Departments d ON dd.department_id=d.department_id
GROUP BY d.department_name;

-- 5). AGGREGATE functon

-- Find the total revenue collected.
SELECT SUM(amount) total_revenue
FROM Billing;

-- Identify the most visited doctor.
SELECT doctor_id,COUNT(*) visits
FROM Appointments
GROUP BY doctor_id
ORDER BY visits DESC
LIMIT 1;

-- Calculate the average consultation fee.
SELECT AVG(consultation_fee)
FROM Doctors;

-- 6). IMPLEMENTING joins

-- Rtrieve a list of doctors along with their department names using INNER JOIN.
SELECT d.name,dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd
ON d.doctor_id=dd.doctor_id
INNER JOIN Departments dep
ON dd.department_id=dep.department_id;

-- Get all patients who have completed appointments using LEFT JOIN.
SELECT p.name,a.status
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id=a.patient_id
WHERE a.status='Completed';

-- Find appointments that have no payments using RIGHT JOIN.
SELECT a.*
FROM Appointments a
RIGHT JOIN Billing b
ON a.appointment_id=b.appointment_id
WHERE b.payment_status IS NULL;

-- Show patients who have never booked an appointment using FULL OUTER JOIN.
SELECT p.*
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id=a.patient_id
WHERE a.appointment_id IS NULL;

-- 7). SUBQUERIES

-- Find doctors who have handled more than 50 patients.
SELECT *
FROM Doctors
WHERE doctor_id IN
(
SELECT doctor_id
FROM Appointments
GROUP BY doctor_id
HAVING COUNT(patient_id) > 50
);

-- Identify the patient who has spent the most on treatments.
SELECT *
FROM Patients
WHERE patient_id =
(
SELECT patient_id
FROM Billing
GROUP BY patient_id
ORDER BY SUM(amount) DESC
LIMIT 1
);
-- Get appointments where the doctor specializes in Dermatology.
SELECT *
FROM Appointments
WHERE doctor_id IN
(
SELECT doctor_id
FROM Doctors
WHERE specialization='Dermatology'
);

-- 8). date and time function

-- Extract the month from appointment_date to count visits per month.
SELECT MONTH(appointment_date) month,
COUNT(*) visits
FROM Appointments
GROUP BY MONTH(appointment_date);

-- Calculate the total hospital stay duration by subtracting admission_date from discharge_date.

-- Format treatment_date as DD-MM-YYYY.
SELECT DATE_FORMAT(treatment_date,'%d-%m-%Y')
FROM Medical_Records;

-- 9). string manipullation

-- Convert all patient names to uppercase.
SELECT UPPER(name)
FROM Patients;

-- Trim whitespace from doctor names.
SELECT TRIM(name)
FROM Doctors;

-- Replace missing phone numbers with "Not Available".
SELECT name,
IFNULL(phone_number,'Not Available')
FROM Patients;

-- 10). window funnction

-- Rank doctors based on the number of patients they have treated.
SELECT doctor_id,
COUNT(patient_id) patients,
RANK() OVER(ORDER BY COUNT(patient_id) DESC) ranking
FROM Appointments
GROUP BY doctor_id;

-- Show the cumulative revenue per month.
SELECT payment_date,
SUM(amount) OVER(ORDER BY payment_date) cumulative_revenue
FROM Billing;

-- Display the running total of appointments made.
SELECT appointment_date,
COUNT(*) OVER(ORDER BY appointment_date) running_total
FROM Appointments;

-- 11). case expression

-- Assign a Patient_Risk_Level: 
--  "High" if they have more than 5 medical records.
-- "Medium" if they have 3-5
-- "Low" otherwise.

SELECT patient_id,
COUNT(record_id),
CASE
WHEN COUNT(record_id) > 5 THEN 'High'
WHEN COUNT(record_id) BETWEEN 3 AND 5 THEN 'Medium'
ELSE 'Low'
END AS Risk_Level
FROM Medical_Records
GROUP BY patient_id;

-- Categorize doctors:
-- "Senior" if they have more than 15 years of experience.
-- "Mid-Level" if they have 5-15 years.
-- "Junior" otherwise.

SELECT name,
CASE
WHEN consultation_fee > 1800 THEN 'Senior'
WHEN consultation_fee BETWEEN 1200 AND 1800 THEN 'Mid-Level'
ELSE 'Junior'
END AS Category
FROM Doctors;



