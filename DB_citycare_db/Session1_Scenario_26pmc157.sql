/* STEP 1: CREATE CITYCARE HOSPITAL DATABASE */

CREATE DATABASE citycare_db;
/* STEP 2: SELECT THE DATABASE FOR USE */
USE citycare_db;
/* STEP 3: CREATE DEPARTMENT TABLE
   department_id is the primary key.
   department_name must be unique.
   All columns are mandatory.

*/
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
    );

/* STEP 4: CREATE DOCTOR TABLE
   doctor_id is the primary key.
   registration_number must be unique.
   email must be unique.
   department_id is a foreign key.
   Every doctor must belong to one department.
*/

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

/* STEP 5: CREATE PATIENT TABLE
   patient_id is the primary key.
   phone_number must be unique.
   CHECK constraint allows only valid blood groups.
*/

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CONSTRAINT chk_blood_group
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

/* STEP 6: CREATE APPOINTMENT TABLE
   appointment_id is the primary key.
   doctor_id references the doctor table.
   patient_id references the patient table.
   appointment_status defaults to Scheduled.
*/

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    CONSTRAINT fk_appointment_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    CONSTRAINT fk_appointment_patient
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CONSTRAINT chk_appointment_status
    CHECK (appointment_status IN
    ('Scheduled', 'Completed', 'Cancelled'))
);


/* STEP 7: DISPLAY ALL TABLES */

SHOW TABLES;

/* DESCRIBE DEPARTMENT TABLE */

DESCRIBE department;
/* DESCRIBE DOCTOR TABLE */

DESCRIBE doctor;
/* DESCRIBE PATIENT TABLE */

DESCRIBE patient;
/* DESCRIBE APPOINTMENT TABLE */

DESCRIBE appointment;
/* STEP 8: INSERT DEPARTMENT DETAILS */

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 4),
('General Medicine', 1);


/* STEP 9: INSERT DOCTOR DETAILS */

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. John Mathew', 'Cardiologist',
 'john@citycare.com', 1),

('MED1002', 'Dr. Sarah Thomas', 'Pediatrician',
 'sarah@citycare.com', 2),

('MED1003', 'Dr. David George', 'Orthopedic Surgeon',
 'david@citycare.com', 3);
 /* STEP 10: INSERT PATIENT DETAILS */

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Arun Kumar', '2000-05-15', '9876543210', 'A+'),

('Anjali Joseph', '1998-08-20', '9876543211', 'O+'),

('Rahul Nair', '2002-03-10', '9876543212', 'B+');

/* STEP 11: INSERT APPOINTMENT DETAILS
   Appointment status automatically defaults to Scheduled.
*/

INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-11 11:30:00', 2, 2);

/* DISPLAY DEPARTMENT RECORDS */

SELECT * FROM department;
/* DISPLAY DOCTOR RECORDS */


SELECT * FROM doctor;

/* DISPLAY PATIENT RECORDS */

SELECT * FROM patient;
/* DISPLAY APPOINTMENT RECORDS */


	/* TEST 1: FOREIGN KEY CONSTRAINT
   Expected error: Foreign key constraint fails.
   Reason: department_id 999 does not exist.
*/

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED1099', 'Dr. Test Doctor', 'Cardiologist',
 'test@citycare.com', 999);

/* TEST 2: CHECK CONSTRAINT
   Expected error: Check constraint is violated.
   Reason: C+ is not a valid blood group.
*/

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2001-01-01', '9876543299', 'C+');

/* TEST 3: UNIQUE CONSTRAINT
   Expected error: Duplicate entry.
   Reason: Phone number 9876543210 already exists.
*/

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Duplicate Patient', '2000-06-15', '9876543210', 'B+');

/* TEST 3: UNIQUE CONSTRAINT
   Expected error: Duplicate entry.
   Reason: Phone number 9876543210 already exists.
*/

/* TEST 4: NOT NULL CONSTRAINT
   Expected error: doctor_name cannot be NULL.
   Reason: doctor_name is declared NOT NULL.
*/

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED1100', NULL, 'Cardiologist',
 'nulltest@citycare.com', 1);
 
 