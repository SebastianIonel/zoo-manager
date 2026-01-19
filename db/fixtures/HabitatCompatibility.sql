-- Insert Habitat Compatibility Data
-- Defines which species can coexist in which habitats

-- Savanna Plains (habitat_id = 1)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (1, 1, 'Y', 'Lions thrive in open grassland environments');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (3, 1, 'Y', 'Elephants natural habitat - require large space');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (11, 1, 'Y', 'Giraffes need open areas with tall vegetation');

-- Tropical Rainforest (habitat_id = 2)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (2, 2, 'Y', 'Tigers need dense forest for hunting and shade');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (9, 2, 'Y', 'Chimpanzees native to tropical forests');

-- Arctic Tundra (habitat_id = 3)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (7, 3, 'Y', 'Penguins require cold climate');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (12, 3, 'Y', 'Polar bears need arctic conditions');

-- Desert Oasis (habitat_id = 4)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (6, 4, 'Y', 'Kangaroos adapted to arid environments');

-- Temperate Forest (habitat_id = 5)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (5, 5, 'Y', 'Brown bears natural habitat');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (10, 5, 'Y', 'Wolves thrive in forest environments');

-- Aquatic Marine (habitat_id = 6)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (8, 6, 'Y', 'Sea turtles require marine environment');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (13, 6, 'Y', 'Dolphins require large marine pools');

-- Mountain Habitat (habitat_id = 7)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (14, 7, 'Y', 'Red pandas native to mountain forests');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (15, 7, 'Y', 'Snow leopards adapted to high altitudes');

-- Bamboo Grove (habitat_id = 8)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (4, 8, 'Y', 'Giant pandas require bamboo forests');

-- Primate Sanctuary (habitat_id = 9)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (9, 9, 'Y', 'Specialized primate habitat with climbing structures');

-- Australian Outback (habitat_id = 10)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (6, 10, 'Y', 'Kangaroos native to Australian outback');

-- Incompatibility examples (predator-prey relationships)
INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (1, 10, 'N', 'Lions would prey on kangaroos - incompatible');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (2, 9, 'N', 'Tigers are predators - cannot share with primates');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (10, 6, 'N', 'Wolves cannot live in aquatic environment');

INSERT INTO HabitatCompatibility (species_id, habitat_id, is_compatible, notes)
VALUES (3, 3, 'N', 'Elephants not adapted to arctic conditions');

COMMIT;
