CREATE OR REPLACE TRIGGER trg_update_habitat_occupancy
AFTER INSERT OR UPDATE OR DELETE ON Animals
FOR EACH ROW
DECLARE
    v_old_habitat_id NUMBER;
    v_new_habitat_id NUMBER;
    v_max_capacity NUMBER;
    v_current_occupancy NUMBER;
BEGIN
    IF INSERTING THEN
        v_new_habitat_id := :NEW.habitat_id;
        IF v_new_habitat_id IS NOT NULL AND :NEW.status = 'ACTIVE' THEN
            SELECT max_capacity, current_occupancy 
            INTO v_max_capacity, v_current_occupancy
            FROM Habitats WHERE habitat_id = v_new_habitat_id;
            
            IF v_current_occupancy >= v_max_capacity THEN
                RAISE_APPLICATION_ERROR(-20001, 'Habitat is at maximum capacity. Cannot add more animals.');
            END IF;
            
            UPDATE Habitats 
            SET current_occupancy = current_occupancy + 1
            WHERE habitat_id = v_new_habitat_id;
        END IF;
        
    ELSIF UPDATING THEN
        v_old_habitat_id := :OLD.habitat_id;
        v_new_habitat_id := :NEW.habitat_id;
        
        IF v_old_habitat_id IS NOT NULL AND v_new_habitat_id IS NOT NULL 
           AND v_old_habitat_id != v_new_habitat_id THEN
            IF :OLD.status = 'ACTIVE' THEN
                UPDATE Habitats 
                SET current_occupancy = current_occupancy - 1
                WHERE habitat_id = v_old_habitat_id;
            END IF;
            
            IF :NEW.status = 'ACTIVE' THEN
                SELECT max_capacity, current_occupancy 
                INTO v_max_capacity, v_current_occupancy
                FROM Habitats WHERE habitat_id = v_new_habitat_id;
                
                IF v_current_occupancy >= v_max_capacity THEN
                    RAISE_APPLICATION_ERROR(-20001, 'Target habitat is at maximum capacity.');
                END IF;
                
                UPDATE Habitats 
                SET current_occupancy = current_occupancy + 1
                WHERE habitat_id = v_new_habitat_id;
            END IF;
        ELSIF :OLD.status != :NEW.status AND v_new_habitat_id IS NOT NULL THEN
            IF :OLD.status = 'ACTIVE' AND :NEW.status != 'ACTIVE' THEN
                UPDATE Habitats 
                SET current_occupancy = current_occupancy - 1
                WHERE habitat_id = v_new_habitat_id;
            ELSIF :OLD.status != 'ACTIVE' AND :NEW.status = 'ACTIVE' THEN
                UPDATE Habitats 
                SET current_occupancy = current_occupancy + 1
                WHERE habitat_id = v_new_habitat_id;
            END IF;
        END IF;
        
    ELSIF DELETING THEN
        v_old_habitat_id := :OLD.habitat_id;
        IF v_old_habitat_id IS NOT NULL AND :OLD.status = 'ACTIVE' THEN
            UPDATE Habitats 
            SET current_occupancy = current_occupancy - 1
            WHERE habitat_id = v_old_habitat_id;
        END IF;
    END IF;
END;
/
