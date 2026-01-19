-- Insert Animals Data
-- Individual animals in the zoo

-- African Lions
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Simba', 1, 1, 'MALE', TO_DATE('2020-03-15', 'YYYY-MM-DD'), TO_DATE('2021-01-10', 'YYYY-MM-DD'), 'Born at Zoo', 180, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Nala', 1, 1, 'FEMALE', TO_DATE('2019-06-20', 'YYYY-MM-DD'), TO_DATE('2020-08-15', 'YYYY-MM-DD'), 'Wildlife Conservation Transfer', 140, 'HEALTHY', 'ACTIVE');

-- Bengal Tigers
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Raja', 2, 2, 'MALE', TO_DATE('2018-05-10', 'YYYY-MM-DD'), TO_DATE('2019-03-20', 'YYYY-MM-DD'), 'India Conservation Program', 210, 'HEALTHY', 'ACTIVE');

-- African Elephants
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Dumbo', 3, 1, 'MALE', TO_DATE('2015-08-22', 'YYYY-MM-DD'), TO_DATE('2017-06-10', 'YYYY-MM-DD'), 'African Wildlife Sanctuary', 5800, 'UNDER_TREATMENT', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Ella', 3, 1, 'FEMALE', TO_DATE('2016-11-05', 'YYYY-MM-DD'), TO_DATE('2018-04-15', 'YYYY-MM-DD'), 'Born at Zoo', 4200, 'HEALTHY', 'ACTIVE');

-- Giant Pandas
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Bao Bao', 4, 8, 'MALE', TO_DATE('2019-09-12', 'YYYY-MM-DD'), TO_DATE('2020-12-01', 'YYYY-MM-DD'), 'China Breeding Program', 95, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Mei Xiang', 4, 8, 'FEMALE', TO_DATE('2018-07-20', 'YYYY-MM-DD'), TO_DATE('2020-12-01', 'YYYY-MM-DD'), 'China Breeding Program', 92, 'HEALTHY', 'ACTIVE');

-- Brown Bears
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Bruno', 5, 5, 'MALE', TO_DATE('2017-04-18', 'YYYY-MM-DD'), TO_DATE('2018-05-22', 'YYYY-MM-DD'), 'Wildlife Rescue', 380, 'HEALTHY', 'ACTIVE');

-- Red Kangaroos
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Joey', 6, 10, 'MALE', TO_DATE('2021-01-30', 'YYYY-MM-DD'), TO_DATE('2021-09-10', 'YYYY-MM-DD'), 'Australian Exchange Program', 82, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Ruby', 6, 10, 'FEMALE', TO_DATE('2020-11-15', 'YYYY-MM-DD'), TO_DATE('2021-09-10', 'YYYY-MM-DD'), 'Australian Exchange Program', 35, 'HEALTHY', 'ACTIVE');

-- Emperor Penguins
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Pingu', 7, 3, 'MALE', TO_DATE('2019-06-25', 'YYYY-MM-DD'), TO_DATE('2020-02-14', 'YYYY-MM-DD'), 'Antarctic Research Station', 36, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Penny', 7, 3, 'FEMALE', TO_DATE('2019-07-10', 'YYYY-MM-DD'), TO_DATE('2020-02-14', 'YYYY-MM-DD'), 'Antarctic Research Station', 32, 'HEALTHY', 'ACTIVE');

-- Green Sea Turtles
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Crush', 8, 6, 'MALE', TO_DATE('2010-05-20', 'YYYY-MM-DD'), TO_DATE('2015-07-30', 'YYYY-MM-DD'), 'Marine Rescue', 190, 'HEALTHY', 'ACTIVE');

-- Chimpanzees
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Caesar', 9, 9, 'MALE', TO_DATE('2015-03-12', 'YYYY-MM-DD'), TO_DATE('2016-08-20', 'YYYY-MM-DD'), 'Congo Conservation', 58, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Koba', 9, 9, 'MALE', TO_DATE('2014-09-08', 'YYYY-MM-DD'), TO_DATE('2016-08-20', 'YYYY-MM-DD'), 'Congo Conservation', 55, 'QUARANTINE', 'ACTIVE');

-- Gray Wolves
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Alpha', 10, 5, 'MALE', TO_DATE('2018-04-15', 'YYYY-MM-DD'), TO_DATE('2019-06-01', 'YYYY-MM-DD'), 'Yellowstone Pack', 48, 'HEALTHY', 'ACTIVE');

INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Luna', 10, 5, 'FEMALE', TO_DATE('2018-04-15', 'YYYY-MM-DD'), TO_DATE('2019-06-01', 'YYYY-MM-DD'), 'Yellowstone Pack', 38, 'HEALTHY', 'ACTIVE');

-- Giraffes
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Geoffrey', 11, 1, 'MALE', TO_DATE('2016-07-20', 'YYYY-MM-DD'), TO_DATE('2018-03-15', 'YYYY-MM-DD'), 'Kenya Wildlife', 1150, 'HEALTHY', 'ACTIVE');

-- Polar Bears
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Aurora', 12, 3, 'FEMALE', TO_DATE('2017-12-10', 'YYYY-MM-DD'), TO_DATE('2019-05-22', 'YYYY-MM-DD'), 'Arctic Conservation', 450, 'HEALTHY', 'ACTIVE');

-- Bottlenose Dolphins
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Flipper', 13, 6, 'MALE', TO_DATE('2015-08-30', 'YYYY-MM-DD'), TO_DATE('2017-02-10', 'YYYY-MM-DD'), 'Marine Rehabilitation', 290, 'HEALTHY', 'ACTIVE');

-- Red Pandas
INSERT INTO Animals (animal_name, species_id, habitat_id, sex, birth_date, acquisition_date, origin, weight_kg, health_status, status)
VALUES ('Rusty', 14, 7, 'MALE', TO_DATE('2020-06-15', 'YYYY-MM-DD'), TO_DATE('2021-11-20', 'YYYY-MM-DD'), 'Himalayan Sanctuary', 4.8, 'HEALTHY', 'ACTIVE');

-- Update habitat occupancy
UPDATE Habitats SET current_occupancy = 5 WHERE habitat_id = 1; -- Savanna Plains
UPDATE Habitats SET current_occupancy = 1 WHERE habitat_id = 2; -- Tropical Rainforest
UPDATE Habitats SET current_occupancy = 3 WHERE habitat_id = 3; -- Arctic Tundra
UPDATE Habitats SET current_occupancy = 3 WHERE habitat_id = 5; -- Temperate Forest
UPDATE Habitats SET current_occupancy = 2 WHERE habitat_id = 6; -- Aquatic Marine
UPDATE Habitats SET current_occupancy = 1 WHERE habitat_id = 7; -- Mountain Habitat
UPDATE Habitats SET current_occupancy = 2 WHERE habitat_id = 8; -- Bamboo Grove
UPDATE Habitats SET current_occupancy = 2 WHERE habitat_id = 9; -- Primate Sanctuary
UPDATE Habitats SET current_occupancy = 2 WHERE habitat_id = 10; -- Australian Outback

COMMIT;
