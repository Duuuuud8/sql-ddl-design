DROP DATABASE IF EXISTS medical_center;

CREATE DATABASE medical_center;

\c medical_center

CREATE TABLE doctors
(
  id SERIAL PRIMARY KEY,
  doctor_name TEXT NOT NULL
);

CREATE TABLE patients
(
  id SERIAL PRIMARY KEY,
  patient_name TEXT NOT NULL
);

CREATE TABLE visits
(
  id SERIAL PRIMARY KEY,
  doctor_id INTEGER NOT NULL REFERENCES doctors(id),
  patient_id INTEGER NOT NULL REFERENCES patients(id),
  visit_date DATE NOT NULL
);

CREATE TABLE diseases
(
  id SERIAL PRIMARY KEY,
  disease TEXT NOT NULL
);

CREATE TABLE visit_diagnoses
(
  visit_id INTEGER REFERENCES visits(id),
  disease_id INTEGER REFERENCES diseases(id),
  PRIMARY KEY (visit_id, disease_id)
);

INSERT INTO docotrs (doctor_name) VALUES ('Dr. Smurf');
INSERT INTO patients (patient_name) VALUES ('Jim Bob');
INSERT INTO diseases (disease) VALUES ('The Clap');

INSERT INTO visits (doctor_id, patient_id, visit_date)
        VALUES (1, 1, 2026-4-26);
INSERT INTO visit_diagnoses (visit_id, disease_id)
        VALUES (1, 1);