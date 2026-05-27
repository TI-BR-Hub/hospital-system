USE hospital_system;

INSERT INTO users (username, password_hash, role)
VALUES
('pietro', 'senha123', 'admin'),
('medico_pietro', 'senha123', 'doctor'),
('recepcionista_pietro', 'senha123', 'receptionist')
ON DUPLICATE KEY UPDATE
    password_hash = VALUES(password_hash),
    role = VALUES(role);

INSERT INTO patients (full_name, cpf, birth_date, gender, phone, email, address)
VALUES (
    'Pietro Venceslau',
    '34509898743',
    '2000-03-11',
    'male',
    '976983726',
    'pietroven@gmail.com',
    'Rua Rosa, RJ'
)
ON DUPLICATE KEY UPDATE
    full_name = VALUES(full_name),
    birth_date = VALUES(birth_date),
    gender = VALUES(gender),
    phone = VALUES(phone),
    email = VALUES(email),
    address = VALUES(address);

INSERT INTO doctors (
    full_name,
    crm,
    specialty,
    phone,
    email
) VALUES
(
    'Dr. Gregory House',
    'CRM12345',
    'Diagnóstico',
    '(31)97777-3333',
    'house@hospital.com'
)
ON DUPLICATE KEY UPDATE
    full_name = VALUES(full_name),
    specialty = VALUES(specialty),
    phone = VALUES(phone),
    email = VALUES(email);

INSERT INTO appointments (
    patient_id,
    doctor_id,
    appointment_date,
    status
) SELECT
    patients.id,
    doctors.id,
    '2026-05-30 09:00:00',
    'scheduled'
FROM patients
JOIN doctors
WHERE patients.cpf = '34509898743'
  AND doctors.crm = 'CRM12345'
  AND NOT EXISTS (
      SELECT 1
      FROM appointments
      WHERE appointments.patient_id = patients.id
        AND appointments.doctor_id = doctors.id
        AND appointments.appointment_date = '2026-05-30 09:00:00'
  );

INSERT INTO medical_records (
    appointment_id,
    symptoms,
    diagnosis,
    notes
) SELECT
    appointments.id,
    'Febre e dor de cabeça',
    'Virose',
    'Repouso e hidratação'
FROM appointments
JOIN patients ON patients.id = appointments.patient_id
JOIN doctors ON doctors.id = appointments.doctor_id
WHERE patients.cpf = '34509898743'
  AND doctors.crm = 'CRM12345'
  AND appointments.appointment_date = '2026-05-30 09:00:00'
ON DUPLICATE KEY UPDATE
    symptoms = VALUES(symptoms),
    diagnosis = VALUES(diagnosis),
    notes = VALUES(notes);


INSERT INTO prescriptions (
    medical_record_id,
    medication_name,
    dosage,
    instructions
) SELECT
    medical_records.id,
    'Paracetamol',
    '500mg',
    'Tomar 1 comprimido a cada 8 horas'
FROM medical_records
JOIN appointments ON appointments.id = medical_records.appointment_id
JOIN patients ON patients.id = appointments.patient_id
JOIN doctors ON doctors.id = appointments.doctor_id
WHERE patients.cpf = '34509898743'
  AND doctors.crm = 'CRM12345'
  AND appointments.appointment_date = '2026-05-30 09:00:00'
  AND NOT EXISTS (
      SELECT 1
      FROM prescriptions
      WHERE prescriptions.medical_record_id = medical_records.id
        AND prescriptions.medication_name = 'Paracetamol'
  );
