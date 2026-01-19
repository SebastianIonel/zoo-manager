-- Insert Food Inventory Data
-- Various types of food for animals

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Beef Chunks', 'MEAT', 500, 8.50, 'Premium Meat Supply Co', TO_DATE('2026-01-10', 'YYYY-MM-DD'), TO_DATE('2026-02-10', 'YYYY-MM-DD'), 'Cold Storage A', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Chicken Whole', 'MEAT', 350, 6.20, 'Premium Meat Supply Co', TO_DATE('2026-01-12', 'YYYY-MM-DD'), TO_DATE('2026-02-12', 'YYYY-MM-DD'), 'Cold Storage A', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Fresh Salmon', 'FISH', 200, 12.00, 'Ocean Fresh Suppliers', TO_DATE('2026-01-15', 'YYYY-MM-DD'), TO_DATE('2026-01-25', 'YYYY-MM-DD'), 'Cold Storage B', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Mackerel', 'FISH', 150, 9.50, 'Ocean Fresh Suppliers', TO_DATE('2026-01-14', 'YYYY-MM-DD'), TO_DATE('2026-01-24', 'YYYY-MM-DD'), 'Cold Storage B', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Carrots', 'VEGETABLES', 400, 1.50, 'Green Valley Farms', TO_DATE('2026-01-08', 'YYYY-MM-DD'), TO_DATE('2026-02-08', 'YYYY-MM-DD'), 'Refrigerated Produce', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Sweet Potatoes', 'VEGETABLES', 300, 2.00, 'Green Valley Farms', TO_DATE('2026-01-08', 'YYYY-MM-DD'), TO_DATE('2026-02-15', 'YYYY-MM-DD'), 'Refrigerated Produce', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Leafy Greens Mix', 'VEGETABLES', 250, 3.20, 'Green Valley Farms', TO_DATE('2026-01-16', 'YYYY-MM-DD'), TO_DATE('2026-01-23', 'YYYY-MM-DD'), 'Refrigerated Produce', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Apples', 'FRUITS', 280, 2.80, 'Fruit Express', TO_DATE('2026-01-11', 'YYYY-MM-DD'), TO_DATE('2026-02-11', 'YYYY-MM-DD'), 'Dry Storage A', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Bananas', 'FRUITS', 320, 1.90, 'Fruit Express', TO_DATE('2026-01-13', 'YYYY-MM-DD'), TO_DATE('2026-01-27', 'YYYY-MM-DD'), 'Dry Storage A', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Melons', 'FRUITS', 180, 3.50, 'Fruit Express', TO_DATE('2026-01-14', 'YYYY-MM-DD'), TO_DATE('2026-02-04', 'YYYY-MM-DD'), 'Dry Storage A', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Bamboo Shoots', 'VEGETABLES', 600, 4.50, 'Exotic Plant Suppliers', TO_DATE('2026-01-10', 'YYYY-MM-DD'), TO_DATE('2026-02-20', 'YYYY-MM-DD'), 'Refrigerated Produce', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Hay', 'GRAINS', 1000, 0.80, 'Farm Supply Depot', TO_DATE('2026-01-05', 'YYYY-MM-DD'), TO_DATE('2026-07-05', 'YYYY-MM-DD'), 'Dry Storage B', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Oats', 'GRAINS', 450, 1.20, 'Farm Supply Depot', TO_DATE('2026-01-06', 'YYYY-MM-DD'), TO_DATE('2026-06-06', 'YYYY-MM-DD'), 'Dry Storage B', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Vitamin Mix', 'SUPPLEMENTS', 50, 25.00, 'Animal Health Pro', TO_DATE('2026-01-07', 'YYYY-MM-DD'), TO_DATE('2027-01-07', 'YYYY-MM-DD'), 'Medical Storage', 'N');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Mineral Blocks', 'SUPPLEMENTS', 80, 15.00, 'Animal Health Pro', TO_DATE('2026-01-07', 'YYYY-MM-DD'), TO_DATE('2027-01-07', 'YYYY-MM-DD'), 'Medical Storage', 'N');

-- Add some expired items for testing
INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Old Lettuce', 'VEGETABLES', 25, 2.00, 'Green Valley Farms', TO_DATE('2025-12-20', 'YYYY-MM-DD'), TO_DATE('2026-01-05', 'YYYY-MM-DD'), 'Refrigerated Produce', 'Y');

INSERT INTO FoodInventory (food_name, food_category, quantity_kg, unit_cost, supplier, purchase_date, expiration_date, storage_location, is_expired)
VALUES ('Expired Fish', 'FISH', 30, 10.00, 'Ocean Fresh Suppliers', TO_DATE('2025-12-15', 'YYYY-MM-DD'), TO_DATE('2025-12-25', 'YYYY-MM-DD'), 'Cold Storage B', 'Y');

COMMIT;
