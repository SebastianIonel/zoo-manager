CREATE OR REPLACE PROCEDURE report_habitat_capacity_analysis(
    p_habitat_id IN NUMBER DEFAULT NULL,
    p_min_occupancy_pct IN NUMBER DEFAULT 0,
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        WITH habitat_stats AS (
            SELECT 
                h.habitat_id,
                h.habitat_name,
                h.habitat_type,
                h.max_capacity,
                h.current_occupancy,
                h.area_sqm,
                h.temperature_celsius,
                h.humidity_percent,
                ROUND((h.current_occupancy / h.max_capacity) * 100, 2) AS occupancy_percentage,
                COUNT(DISTINCT a.species_id) AS species_diversity,
                ROUND(h.area_sqm / NULLIF(h.current_occupancy, 0), 2) AS area_per_animal
            FROM Habitats h
            LEFT JOIN Animals a ON h.habitat_id = a.habitat_id AND a.status = 'ACTIVE'
            WHERE (p_habitat_id IS NULL OR h.habitat_id = p_habitat_id)
            GROUP BY h.habitat_id, h.habitat_name, h.habitat_type, h.max_capacity, 
                     h.current_occupancy, h.area_sqm, h.temperature_celsius, h.humidity_percent
        ),
        species_compatibility AS (
            SELECT 
                h.habitat_id,
                COUNT(CASE WHEN hc.is_compatible = 'Y' THEN 1 END) AS compatible_species_count,
                COUNT(CASE WHEN hc.is_compatible = 'N' THEN 1 END) AS incompatible_species_count
            FROM Habitats h
            LEFT JOIN HabitatCompatibility hc ON h.habitat_id = hc.habitat_id
            GROUP BY h.habitat_id
        ),
        predator_prey_check AS (
            SELECT 
                a.habitat_id,
                CASE 
                    WHEN COUNT(DISTINCT CASE WHEN s.diet_type = 'CARNIVORE' THEN a.animal_id END) > 0
                         AND COUNT(DISTINCT CASE WHEN s.diet_type IN ('HERBIVORE', 'OMNIVORE') THEN a.animal_id END) > 0
                    THEN 'WARNING: Mixed predator-prey'
                    ELSE 'Safe cohabitation'
                END AS safety_status
            FROM Animals a
            INNER JOIN Species s ON a.species_id = s.species_id
            WHERE a.status = 'ACTIVE'
            GROUP BY a.habitat_id
        )
        SELECT 
            hs.habitat_id,
            hs.habitat_name,
            hs.habitat_type,
            hs.current_occupancy,
            hs.max_capacity,
            hs.max_capacity - hs.current_occupancy AS available_slots,
            hs.occupancy_percentage,
            hs.area_sqm,
            hs.area_per_animal,
            hs.species_diversity,
            sc.compatible_species_count,
            sc.incompatible_species_count,
            ppc.safety_status,
            CASE 
                WHEN hs.occupancy_percentage >= 90 THEN 'FULL - No capacity'
                WHEN hs.occupancy_percentage >= 70 THEN 'HIGH - Limited capacity'
                WHEN hs.occupancy_percentage >= 40 THEN 'MODERATE - Good capacity'
                ELSE 'LOW - Plenty of space'
            END AS capacity_status,
            CASE 
                WHEN hs.occupancy_percentage < 20 THEN 'Consider adding animals'
                WHEN hs.occupancy_percentage > 85 THEN 'Nearing capacity - plan expansion'
                WHEN ppc.safety_status LIKE 'WARNING%' THEN 'Review species compatibility'
                ELSE 'Optimal conditions'
            END AS recommendation
        FROM habitat_stats hs
        LEFT JOIN species_compatibility sc ON hs.habitat_id = sc.habitat_id
        LEFT JOIN predator_prey_check ppc ON hs.habitat_id = ppc.habitat_id
        WHERE hs.occupancy_percentage >= p_min_occupancy_pct
        ORDER BY hs.occupancy_percentage DESC, hs.habitat_name;
END;
/
