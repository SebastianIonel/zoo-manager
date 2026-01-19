CREATE OR REPLACE PROCEDURE report_food_nutrition_management(
    p_diet_type IN VARCHAR2 DEFAULT NULL,
    p_days_ahead IN NUMBER DEFAULT 7,
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        WITH animal_nutrition_needs AS (
            SELECT 
                a.animal_id,
                a.animal_name,
                s.common_name AS species_name,
                s.diet_type,
                a.weight_kg,
                s.activity_level,
                -- Calculate daily food requirement based on weight and activity
                CASE s.activity_level
                    WHEN 'HIGH' THEN a.weight_kg * 0.05
                    WHEN 'MEDIUM' THEN a.weight_kg * 0.03
                    ELSE a.weight_kg * 0.02
                END AS daily_food_requirement_kg,
                CASE s.diet_type
                    WHEN 'CARNIVORE' THEN 'MEAT,FISH'
                    WHEN 'HERBIVORE' THEN 'VEGETABLES,FRUITS,GRAINS'
                    ELSE 'MEAT,FISH,VEGETABLES,FRUITS,GRAINS'
                END AS required_food_categories
            FROM Animals a
            INNER JOIN Species s ON a.species_id = s.species_id
            WHERE a.status = 'ACTIVE'
                AND (p_diet_type IS NULL OR s.diet_type = p_diet_type)
        ),
        food_consumption_forecast AS (
            SELECT 
                s.diet_type,
                fi.food_category,
                fi.food_name,
                SUM(ann.daily_food_requirement_kg) * p_days_ahead AS total_forecast_consumption_kg
            FROM animal_nutrition_needs ann
            INNER JOIN Species s ON s.diet_type = ann.diet_type
            CROSS JOIN FoodInventory fi
            WHERE (
                (s.diet_type = 'CARNIVORE' AND fi.food_category IN ('MEAT', 'FISH'))
                OR (s.diet_type = 'HERBIVORE' AND fi.food_category IN ('VEGETABLES', 'FRUITS', 'GRAINS'))
                OR (s.diet_type = 'OMNIVORE' AND fi.food_category IN ('MEAT', 'FISH', 'VEGETABLES', 'FRUITS', 'GRAINS'))
            )
            AND fi.is_expired = 'N'
            GROUP BY s.diet_type, fi.food_category, fi.food_name
        ),
        inventory_status AS (
            SELECT 
                fi.food_id,
                fi.food_name,
                fi.food_category,
                fi.quantity_kg AS current_stock_kg,
                fi.unit_cost,
                fi.expiration_date,
                TRUNC(fi.expiration_date - SYSDATE) AS days_until_expiration,
                fi.storage_location,
                fi.supplier,
                CASE 
                    WHEN fi.is_expired = 'Y' THEN 'EXPIRED - DISPOSE'
                    WHEN TRUNC(fi.expiration_date - SYSDATE) <= 3 THEN 'CRITICAL - Use immediately'
                    WHEN TRUNC(fi.expiration_date - SYSDATE) <= 7 THEN 'WARNING - Use soon'
                    ELSE 'GOOD'
                END AS expiration_status
            FROM FoodInventory fi
        ),
        stock_requirements AS (
            SELECT 
                ist.food_id,
                ist.food_name,
                ist.food_category,
                ist.current_stock_kg,
                NVL(fcf.total_forecast_consumption_kg, 0) AS forecast_consumption_kg,
                ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0) AS stock_balance_kg,
                ist.days_until_expiration,
                ist.expiration_status,
                ist.unit_cost,
                ist.storage_location,
                ist.supplier,
                CASE 
                    WHEN ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0) < 0 
                        THEN 'INSUFFICIENT - Order needed'
                    WHEN ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0) < 50 
                        THEN 'LOW - Monitor closely'
                    ELSE 'SUFFICIENT'
                END AS stock_status,
                CASE 
                    WHEN ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0) < 0 
                        THEN ABS(ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0))
                    ELSE 0
                END AS order_quantity_kg,
                CASE 
                    WHEN ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0) < 0 
                        THEN ABS(ist.current_stock_kg - NVL(fcf.total_forecast_consumption_kg, 0)) * ist.unit_cost
                    ELSE 0
                END AS estimated_order_cost
            FROM inventory_status ist
            LEFT JOIN food_consumption_forecast fcf 
                ON ist.food_name = fcf.food_name 
                AND ist.food_category = fcf.food_category
        ),
        critical_items AS (
            SELECT 
                food_category,
                COUNT(*) AS critical_item_count
            FROM stock_requirements
            WHERE stock_status = 'INSUFFICIENT - Order needed' 
                OR expiration_status LIKE 'CRITICAL%'
            GROUP BY food_category
        )
        SELECT 
            sr.food_id,
            sr.food_name,
            sr.food_category,
            sr.current_stock_kg,
            sr.forecast_consumption_kg,
            sr.stock_balance_kg,
            sr.stock_status,
            sr.order_quantity_kg,
            sr.estimated_order_cost,
            sr.days_until_expiration,
            sr.expiration_status,
            sr.storage_location,
            sr.supplier,
            sr.unit_cost,
            ci.critical_item_count AS category_critical_items,
            CASE 
                WHEN sr.expiration_status = 'EXPIRED - DISPOSE' THEN 'P1: Dispose immediately'
                WHEN sr.stock_status = 'INSUFFICIENT - Order needed' THEN 'P2: Order urgently'
                WHEN sr.expiration_status LIKE 'CRITICAL%' THEN 'P3: Use or dispose soon'
                WHEN sr.stock_status = 'LOW - Monitor closely' THEN 'P4: Plan to reorder'
                ELSE 'P5: No action needed'
            END AS action_priority
        FROM stock_requirements sr
        LEFT JOIN critical_items ci ON sr.food_category = ci.food_category
        WHERE NOT EXISTS (
            -- Exclude items where ALL animals that could eat this food have been fed today
            SELECT 1
            FROM FeedingSchedules fs
            WHERE fs.food_id = sr.food_id
                AND fs.feeding_date = TRUNC(SYSDATE)
                AND fs.status = 'COMPLETED'
                AND NOT EXISTS (
                    SELECT 1 
                    FROM Animals a2
                    INNER JOIN Species s2 ON a2.species_id = s2.species_id
                    WHERE a2.status = 'ACTIVE'
                        AND (
                            (s2.diet_type = 'CARNIVORE' AND sr.food_category IN ('MEAT', 'FISH'))
                            OR (s2.diet_type = 'HERBIVORE' AND sr.food_category IN ('VEGETABLES', 'FRUITS', 'GRAINS'))
                            OR (s2.diet_type = 'OMNIVORE')
                        )
                        AND NOT EXISTS (
                            SELECT 1 
                            FROM FeedingSchedules fs2 
                            WHERE fs2.animal_id = a2.animal_id 
                                AND fs2.feeding_date = TRUNC(SYSDATE)
                                AND fs2.status = 'COMPLETED'
                        )
                )
        )
        ORDER BY 
            CASE sr.expiration_status
                WHEN 'EXPIRED - DISPOSE' THEN 1
                WHEN 'CRITICAL - Use immediately' THEN 2
                ELSE 3
            END,
            CASE sr.stock_status
                WHEN 'INSUFFICIENT - Order needed' THEN 1
                WHEN 'LOW - Monitor closely' THEN 2
                ELSE 3
            END,
            sr.days_until_expiration NULLS LAST,
            sr.food_category,
            sr.food_name;
END;
/
