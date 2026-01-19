CREATE OR REPLACE TRIGGER trg_update_food_inventory
AFTER UPDATE OF status ON FeedingSchedules
FOR EACH ROW
WHEN (NEW.status = 'COMPLETED' AND OLD.status != 'COMPLETED')
BEGIN
    UPDATE FoodInventory
    SET quantity_kg = quantity_kg - :NEW.quantity_kg,
        updated_at = CURRENT_TIMESTAMP
    WHERE food_id = :NEW.food_id;
    
    DECLARE
        v_remaining NUMBER;
    BEGIN
        SELECT quantity_kg INTO v_remaining
        FROM FoodInventory
        WHERE food_id = :NEW.food_id;
        
        IF v_remaining < 50 THEN
            DBMS_OUTPUT.PUT_LINE('WARNING: Low stock alert for food_id ' || :NEW.food_id || 
                                 '. Remaining: ' || v_remaining || ' kg');
        END IF;
    END;
END;
/
