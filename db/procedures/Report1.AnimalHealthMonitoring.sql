CREATE OR REPLACE PROCEDURE report_animal_health_monitoring(
    p_species_id IN NUMBER DEFAULT NULL,
    p_health_status IN VARCHAR2 DEFAULT NULL,
    p_start_date IN DATE DEFAULT NULL,
    p_end_date IN DATE DEFAULT NULL,
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT 
            a.animal_id,
            a.animal_name,
            s.common_name AS species_name,
            s.scientific_name,
            a.sex,
            TRUNC(MONTHS_BETWEEN(SYSDATE, a.birth_date) / 12, 1) AS age_years,
            a.weight_kg,
            a.health_status,
            h.habitat_name,
            vr.visit_date AS last_visit_date,
            vr.visit_type AS last_visit_type,
            vr.diagnosis AS last_diagnosis,
            vr.treatment AS last_treatment,
            vr.veterinarian_name,
            vr.follow_up_date,
            COUNT(vr2.record_id) AS total_visits,
            CASE 
                WHEN a.health_status = 'CRITICAL' THEN 'URGENT'
                WHEN a.health_status = 'UNDER_TREATMENT' THEN 'MONITOR'
                WHEN a.health_status = 'QUARANTINE' THEN 'ISOLATED'
                ELSE 'ROUTINE'
            END AS care_priority
        FROM Animals a
        INNER JOIN Species s ON a.species_id = s.species_id
        LEFT JOIN Habitats h ON a.habitat_id = h.habitat_id
        LEFT JOIN (
            SELECT animal_id, MAX(visit_date) AS max_visit_date
            FROM VeterinaryRecords
            GROUP BY animal_id
        ) latest_visit ON a.animal_id = latest_visit.animal_id
        LEFT JOIN VeterinaryRecords vr ON a.animal_id = vr.animal_id 
            AND vr.visit_date = latest_visit.max_visit_date
        LEFT JOIN VeterinaryRecords vr2 ON a.animal_id = vr2.animal_id
        WHERE a.status = 'ACTIVE'
            AND (p_species_id IS NULL OR a.species_id = p_species_id)
            AND (p_health_status IS NULL OR a.health_status = p_health_status)
            AND (p_start_date IS NULL OR vr.visit_date >= p_start_date)
            AND (p_end_date IS NULL OR vr.visit_date <= p_end_date)
        GROUP BY 
            a.animal_id, a.animal_name, s.common_name, s.scientific_name,
            a.sex, a.birth_date, a.weight_kg, a.health_status, h.habitat_name,
            vr.visit_date, vr.visit_type, vr.diagnosis, vr.treatment,
            vr.veterinarian_name, vr.follow_up_date
        ORDER BY 
            CASE a.health_status 
                WHEN 'CRITICAL' THEN 1 
                WHEN 'UNDER_TREATMENT' THEN 2 
                WHEN 'QUARANTINE' THEN 3 
                ELSE 4 
            END,
            a.animal_name;
END;
/
