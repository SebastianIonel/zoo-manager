-- Insert Veterinary Records Data
-- Medical history for various animals

-- Dumbo's treatment (Under Treatment status)
INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name, follow_up_date)
VALUES (4, TO_DATE('2026-01-10', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Minor foot infection', 'Antibiotics prescribed, daily cleaning required', 'Dr. Sarah Johnson', TO_DATE('2026-01-24', 'YYYY-MM-DD'));

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, medication, veterinarian_name)
VALUES (4, TO_DATE('2025-11-15', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'General health check - All normal', 'None required', 'Multivitamin supplement', 'Dr. Sarah Johnson');

-- Koba's quarantine
INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name, follow_up_date)
VALUES (15, TO_DATE('2026-01-12', 'YYYY-MM-DD'), 'EMERGENCY', 'Respiratory infection detected during routine check', 'Isolation required, antibiotic treatment started', 'Dr. Michael Chen', TO_DATE('2026-01-26', 'YYYY-MM-DD'));

-- Regular vaccinations
INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (1, TO_DATE('2025-12-05', 'YYYY-MM-DD'), 'VACCINATION', 'Rabies vaccine - Annual', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (2, TO_DATE('2025-12-05', 'YYYY-MM-DD'), 'VACCINATION', 'Rabies vaccine - Annual', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (3, TO_DATE('2025-11-20', 'YYYY-MM-DD'), 'VACCINATION', 'Rabies and Tetanus - Annual', 'Dr. Sarah Johnson');

-- Routine checkups
INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (6, TO_DATE('2025-12-10', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Healthy - Weight slightly below target', 'Increase food portions by 10%', 'Dr. James Wilson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (7, TO_DATE('2025-12-12', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Excellent health - Optimal weight', 'Continue current diet and exercise', 'Dr. James Wilson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (8, TO_DATE('2025-10-15', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Joint stiffness noted - Age related', 'Pain management supplements added to diet', 'Dr. Sarah Johnson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (9, TO_DATE('2025-12-20', 'YYYY-MM-DD'), 'VACCINATION', 'Multi-species vaccine - Annual', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (10, TO_DATE('2025-12-20', 'YYYY-MM-DD'), 'VACCINATION', 'Multi-species vaccine - Annual', 'Dr. Emily Rodriguez');

-- More checkups
INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (11, TO_DATE('2025-11-30', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Perfect health', 'No treatment needed', 'Dr. Michael Chen');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (12, TO_DATE('2025-12-01', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Minor dehydration', 'Increase water intake, monitor closely', 'Dr. Michael Chen');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name, follow_up_date)
VALUES (13, TO_DATE('2025-09-15', 'YYYY-MM-DD'), 'EMERGENCY', 'Shell damage from habitat debris', 'Cleaned wound, applied protective coating', 'Dr. Sarah Johnson', TO_DATE('2025-10-15', 'YYYY-MM-DD'));

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (13, TO_DATE('2025-10-15', 'YYYY-MM-DD'), 'FOLLOWUP', 'Shell healing well', 'Continue monitoring', 'Dr. Sarah Johnson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, medication, veterinarian_name)
VALUES (14, TO_DATE('2025-11-10', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Dental issues detected', 'Dental cleaning performed', 'Dental care supplements', 'Dr. James Wilson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (16, TO_DATE('2025-12-08', 'YYYY-MM-DD'), 'VACCINATION', 'Rabies and Distemper - Annual', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, vaccination, veterinarian_name)
VALUES (17, TO_DATE('2025-12-08', 'YYYY-MM-DD'), 'VACCINATION', 'Rabies and Distemper - Annual', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (18, TO_DATE('2025-10-20', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Healthy - Good growth pattern', 'Continue current care regimen', 'Dr. Sarah Johnson');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (19, TO_DATE('2025-11-25', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Excellent cardiovascular health', 'No changes needed', 'Dr. Michael Chen');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (20, TO_DATE('2025-12-15', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Healthy - Adapting well to environment', 'Continue socialization program', 'Dr. Emily Rodriguez');

INSERT INTO VeterinaryRecords (animal_id, visit_date, visit_type, diagnosis, treatment, veterinarian_name)
VALUES (21, TO_DATE('2025-12-18', 'YYYY-MM-DD'), 'ROUTINE_CHECKUP', 'Healthy - Optimal weight and activity', 'Continue current diet', 'Dr. James Wilson');

COMMIT;
