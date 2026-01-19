-- Insert Habitats Data
-- Various habitat types in the zoo

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Savanna Plains', 'Open Grassland', 28, 45, 'Sandy Loam', 'Freshwater Pool', 15, 0, 5000);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Tropical Rainforest', 'Forest', 26, 85, 'Rich Humus', 'Stream', 20, 0, 3500);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Arctic Tundra', 'Cold Climate', -5, 60, 'Permafrost', 'Ice Pool', 8, 0, 2000);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Desert Oasis', 'Arid', 35, 20, 'Sand', 'Small Pond', 10, 0, 2500);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Temperate Forest', 'Forest', 15, 65, 'Forest Floor', 'Creek', 12, 0, 4000);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Aquatic Marine', 'Marine', 10, 100, NULL, 'Saltwater Tank', 15, 0, 8000);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Mountain Habitat', 'Mountainous', 5, 50, 'Rocky', 'Mountain Stream', 6, 0, 3000);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Bamboo Grove', 'Forest', 18, 70, 'Fertile Soil', 'Pond', 4, 0, 1500);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Primate Sanctuary', 'Forest', 24, 75, 'Clay Soil', 'Natural Spring', 10, 0, 2800);

INSERT INTO Habitats (habitat_name, habitat_type, temperature_celsius, humidity_percent, soil_type, water_type, max_capacity, current_occupancy, area_sqm)
VALUES ('Australian Outback', 'Grassland', 30, 35, 'Red Earth', 'Water Hole', 25, 0, 6000);

COMMIT;
