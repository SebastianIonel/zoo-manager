CREATE OR REPLACE TRIGGER trg_validate_feeding_schedule
BEFORE INSERT OR UPDATE ON FeedingSchedules
FOR EACH ROW
DECLARE
    v_diet_type VARCHAR2(20);
    v_food_category VARCHAR2(50);
    v_animal_weight NUMBER;
    v_activity_level VARCHAR2(20);
    v_max_daily_intake NUMBER;
    v_total_today NUMBER;
BEGIN
    SELECT s.diet_type, a.weight_kg, s.activity_level
    INTO v_diet_type, v_animal_weight, v_activity_level
    FROM Animals a
    INNER JOIN Species s ON a.species_id = s.species_id
    WHERE a.animal_id = :NEW.animal_id;
    
    SELECT food_category INTO v_food_category
    FROM FoodInventory
    WHERE food_id = :NEW.food_id;
    
    IF v_diet_type = 'CARNIVORE' AND v_food_category NOT IN ('MEAT', 'FISH', 'SUPPLEMENTS') THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Invalid food for carnivore. Only MEAT, FISH, or SUPPLEMENTS allowed.');
    ELSIF v_diet_type = 'HERBIVORE' AND v_food_category NOT IN ('VEGETABLES', 'FRUITS', 'GRAINS', 'SUPPLEMENTS') THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Invalid food for herbivore. Only VEGETABLES, FRUITS, GRAINS, or SUPPLEMENTS allowed.');
    END IF;
    
    v_max_daily_intake := CASE v_activity_level
        WHEN 'HIGH' THEN v_animal_weight * 0.05
        WHEN 'MEDIUM' THEN v_animal_weight * 0.03
        ELSE v_animal_weight * 0.02
    END;
    
    SELECT NVL(SUM(quantity_kg), 0) INTO v_total_today
    FROM FeedingSchedules
    WHERE animal_id = :NEW.animal_id
        AND feeding_date = :NEW.feeding_date
        AND feeding_id != NVL(:NEW.feeding_id, -1);  -- Exclude current record if updating
    
    IF (v_total_today + :NEW.quantity_kg) > (v_max_daily_intake * 1.2) THEN
        RAISE_APPLICATION_ERROR(-20004, 
            'Total daily feeding (' || ROUND(v_total_today + :NEW.quantity_kg, 2) || 
            ' kg) exceeds safe limit (' || ROUND(v_max_daily_intake * 1.2, 2) || ' kg) for this animal.');
    END IF;
    
    DECLARE
        v_available_qty NUMBER;
    BEGIN
        SELECT quantity_kg INTO v_available_qty
        FROM FoodInventory
        WHERE food_id = :NEW.food_id AND is_expired = 'N';
        
        IF v_available_qty < :NEW.quantity_kg THEN
            RAISE_APPLICATION_ERROR(-20005, 
                'Insufficient food stock. Available: ' || v_available_qty || ' kg, Required: ' || :NEW.quantity_kg || ' kg');
        END IF;
    END;
END;
/
