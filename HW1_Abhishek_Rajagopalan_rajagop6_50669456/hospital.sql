/*DROP TABLE IF EXISTS Prescriptions;
DROP TABLE IF EXISTS Medical_Records;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Departments;

-- Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(256),
    head_doctor_id INT
);

-- Doctors
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Department Head Foreign Key
ALTER TABLE Departments
ADD CONSTRAINT fk_head_doctor
FOREIGN KEY (head_doctor_id) REFERENCES Doctors(doctor_id);

-- Patients
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    date_of_birth DATE,
    gender CHAR(1),
    phone VARCHAR(15)
);

-- Appointments
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_datetime TIMESTAMP,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Prescriptions
CREATE TABLE Prescriptions (
    prescription_id INT PRIMARY KEY,
    appointment_id INT,
    medication VARCHAR(100),
    dosage VARCHAR(50),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- Medical Records
CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    notes VARCHAR(1000),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Insert Departments
INSERT INTO Departments (department_id, department_name) VALUES
(101, 'Cardiology'),
(102, 'Neurology');

-- Insert Doctors
INSERT INTO Doctors VALUES
(201, 'Dr. Alice Smith', 'Cardiologist', 101),
(202, 'Dr. Bob Johnson', 'Neurologist', 102),
(203, 'Dr. Eva Lee', 'Cardiologist', 101);

-- Assign Department Heads
UPDATE Departments SET head_doctor_id = 201 WHERE department_id = 101;
UPDATE Departments SET head_doctor_id = 202 WHERE department_id = 102;

-- Insert Patients
INSERT INTO Patients VALUES
(1, 'Alice Brown', '1985-03-15', 'F', '555-1234'),
(2, 'Bob Green', '1990-07-22', 'M', '555-5678'),
(3, 'Charlie White', '1978-11-05', 'M', '555-8765');

-- Insert Appointments
INSERT INTO Appointments VALUES
(301, 1, 201, '2023-10-01 09:00:00', 'Completed'),
(302, 2, 202, '2023-10-02 10:30:00', 'Scheduled'),
(303, 3, 203, '2023-10-03 14:00:00', 'Completed'),
(304, 3, 203, '2023-10-03 15:00:00', 'Cancelled');

-- Insert Prescriptions
INSERT INTO Prescriptions VALUES
(401, 301, 'Amlodipine', '10mg/day'),
(402, 302, 'Ibuprofen', '400mg'),
(403, 303, 'Aspirin', '81mg/day');

-- Insert Medical Records
INSERT INTO Medical_Records VALUES
(501, 1, 201, 'Hypertension', 'Monitor BP weekly'),
(502, 2, 202, 'Migraine', 'Prescribed rest and fluids'),
(503, 3, 203, 'Migraine', 'Advised to avoid triggers'),
(504, 3, 203, 'Hypertension', 'Start low-sodium diet'); 

select * from appointments 


-Queries
1)
SELECT DISTINCT p.patient_id, p.name
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
JOIN Departments dept ON d.department_id = dept.department_id
WHERE dept.department_name = 'Cardiology'; 

2)
SELECT DATE_TRUNC('month', appointment_datetime) AS month,
COUNT(*) AS count_of_appointments
FROM Appointments
WHERE EXTRACT(YEAR FROM appointment_datetime) = 2023
GROUP BY month
ORDER BY month; 

3)
SELECT d.doctor_id, d.name
FROM Doctors d
LEFT JOIN Appointments a
ON d.doctor_id = a.doctor_id
AND a.appointment_datetime >= NOW() - INTERVAL '30 days'
WHERE a.appointment_id IS NULL;

4) 
SELECT p.patient_id, p.name, a.appointment_datetime::date AS appointment_date, COUNT(*) AS count_per_day
FROM Patients p
INNER JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.name, a.appointment_datetime::date 
HAVING COUNT(*) > 1; 

5)
SELECT medication, COUNT(*) AS prescription_count
FROM Prescriptions
GROUP BY medication
ORDER BY prescription_count DESC
LIMIT 1;
*/