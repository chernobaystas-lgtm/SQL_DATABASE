USE FullHospital2;
GO

INSERT INTO Departments (Name, Building) VALUES
(N'Cardiology', 1),
(N'Neurology', 6),
(N'Surgery', 7),
(N'Pediatrics', 8),
(N'Oncology', 1),
(N'Intensive Care', 6),
(N'Traumatology', 7),
(N'Ophthalmology', 8),
(N'Dermatology', 2),
(N'Endocrinology', 3),
(N'Gastroenterology', 4),
(N'Urology', 5),
(N'Pulmonology', 6),
(N'Hematology', 7),
(N'Immunology', 8);

INSERT INTO Doctors (Name, Premium, Salary, Surname) VALUES
(N'Gregory', 500.00, 3500.00, N'House'),
(N'James', 0.00, 2800.00, N'Wilson'),
(N'Lisa', 750.00, 4200.00, N'Cuddy'),
(N'Eric', 200.00, 2400.00, N'Foreman'),
(N'Allison', 0.00, 2100.00, N'Cameron'),
(N'Robert', 300.00, 2500.00, N'Chase'),
(N'Stephen', 0.00, 3100.00, N'Strange'),
(N'John', 150.00, 1900.00, N'Watson'),
(N'Helen', 400.00, 3200.00, N'Williams'),
(N'Derek', 600.00, 3900.00, N'Shepherd'),
(N'Meredith', 350.00, 3300.00, N'Grey'),
(N'Cristina', 450.00, 3600.00, N'Yang'),
(N'Miranda', 550.00, 3800.00, N'Bailey'),
(N'Richard', 700.00, 4100.00, N'Webber'),
(N'Alex', 100.00, 2300.00, N'Karev');

INSERT INTO Specializations (Name) VALUES
(N'Diagnostician'),
(N'Oncologist'),
(N'Neurologist'),
(N'Surgeon'),
(N'Immunologist'),
(N'Psychiatrist'),
(N'Cardiologist'),
(N'Pediatrician'),
(N'Traumatologist'),
(N'Ophthalmologist'),
(N'Dermatologist'),
(N'Endocrinologist'),
(N'Gastroenterologist'),
(N'Urologist'),
(N'Pulmonologist');

INSERT INTO Sponsors (Name) VALUES
(N'Umbrella Corporation'),
(N'Stark Industries'),
(N'Wayne Enterprises'),
(N'Red Cross Foundation'),
(N'BioTech Global'),
(N'MedLife Group'),
(N'HealthCare Partners'),
(N'Apex Medical'),
(N'Nova Pharma'),
(N'Horizon Labs'),
(N'Quantum Health'),
(N'Titan Diagnostics'),
(N'Omega Clinic Fund'),
(N'Vanguard Bio'),
(N'Zenith Care');

INSERT INTO Examinations (Name) VALUES
(N'General Blood Test'),
(N'Brain MRI'),
(N'Chest X-Ray'),
(N'ECG'),
(N'Ultrasound'),
(N'CT Scan'),
(N'Biopsy'),
(N'Endoscopy'),
(N'EEG'),
(N'Spirometry'),
(N'Allergy Test'),
(N'Bone Densitometry'),
(N'Angiography'),
(N'Colonoscopy'),
(N'Echocardiography');

INSERT INTO DoctorsSpecializations (DoctorId, SpecializationId) VALUES
(1, 1), (2, 2), (3, 1), (4, 3), (5, 5),
(6, 4), (7, 3), (8, 6), (9, 7), (10, 3),
(11, 4), (12, 7), (13, 4), (14, 4), (15, 8);

INSERT INTO Donations (Amount, [Date], DepartmentId, SponsorId) VALUES
(50000.00, '2026-01-15', 1, 1),
(12000.00, '2026-02-10', 2, 2),
(100000.00, '2026-03-20', 3, 3),
(7500.00, '2026-04-05', 4, 4),
(25000.00, '2026-05-12', 5, 5),
(15000.00, '2026-06-01', 6, 6),
(30000.00, '2026-06-18', 7, 7),
(45000.00, '2026-07-22', 8, 8),
(18000.00, '2026-08-14', 9, 9),
(22000.00, '2026-09-09', 10, 10),
(9000.00, '2026-09-25', 11, 11),
(60000.00, '2026-10-11', 12, 12),
(33000.00, '2026-10-29', 13, 13),
(41000.00, '2026-11-10', 14, 14),
(27000.00, '2026-11-25', 15, 15);

INSERT INTO Vacations (StartDate, EndDate, DoctorId) VALUES
('2026-01-10', '2026-01-24', 1),
('2026-02-01', '2026-02-14', 2),
('2026-03-05', '2026-03-19', 3),
('2026-04-10', '2026-04-20', 4),
('2026-05-01', '2026-05-15', 5),
('2026-06-10', '2026-06-25', 6),
('2026-07-01', '2026-07-14', 7),
('2026-07-15', '2026-07-30', 8),
('2026-08-01', '2026-08-15', 9),
('2026-08-16', '2026-08-31', 10),
('2026-09-01', '2026-09-14', 11),
('2026-09-15', '2026-09-29', 12),
('2026-10-01', '2026-10-14', 13),
('2026-10-15', '2026-10-29', 14),
('2026-11-01', '2026-11-15', 15);

INSERT INTO Wards (Name, Places, DepartmentId) VALUES
(N'W-101', 4, 1),
(N'W-102', 60, 1),
(N'W-103', 55, 5),
(N'W-601', 45, 2),
(N'W-602', 65, 6),
(N'W-701', 30, 3),
(N'W-702', 25, 7),
(N'W-801', 50, 4),
(N'W-802', 60, 8),
(N'W-201', 4, 9),
(N'W-301', 12, 10),
(N'W-401', 8, 11),
(N'W-501', 15, 12),
(N'W-603', 10, 13),
(N'W-803', 20, 15);

INSERT INTO DoctorsExaminations (StartTime, EndTime, DoctorId, ExaminationId, WardId) VALUES
('08:30', '09:30', 1, 1, 1),
('09:30', '10:30', 2, 2, 1),
('10:30', '11:30', 3, 3, 2),
('11:30', '12:30', 4, 4, 2),
('12:30', '13:30', 5, 5, 1),
('13:30', '14:30', 6, 6, 4),
('14:30', '15:30', 7, 7, 4),
('15:30', '16:30', 8, 8, 5),
('16:30', '17:30', 9, 9, 5),
('09:00', '10:00', 10, 10, 5),
('10:00', '11:00', 11, 11, 6),
('11:00', '12:00', 12, 12, 8),
('12:00', '13:00', 13, 13, 10),
('13:00', '14:00', 14, 14, 11),
('14:00', '15:00', 15, 15, 12);
