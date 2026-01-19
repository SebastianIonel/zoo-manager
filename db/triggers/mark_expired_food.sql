CREATE OR REPLACE TRIGGER trg_mark_expired_food
BEFORE INSERT OR UPDATE ON FoodInventory
FOR EACH ROW
BEGIN
    IF :NEW.expiration_date < TRUNC(SYSDATE) THEN
        :NEW.is_expired := 'Y';
    ELSE
        :NEW.is_expired := 'N';
    END IF;
    
    :NEW.updated_at := CURRENT_TIMESTAMP;
    
    IF :NEW.quantity_kg < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Food quantity cannot be negative.');
    END IF;
END;
/
