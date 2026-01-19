-- Insert Feeding Schedules Data
-- Recent and upcoming feeding schedules

-- Lions (Simba and Nala) - Carnivores
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (1, 1, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 8, '08:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (1, 2, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 3, '16:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (2, 1, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 6, '08:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (2, 2, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2.5, '16:00', 'COMPLETED');

-- Today's feeding (Jan 18, 2026)
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (1, 1, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 8, '08:00', 'SCHEDULED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (2, 1, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 6, '08:00', 'SCHEDULED');

-- Bengal Tiger (Raja)
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (3, 1, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 10, '09:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (3, 1, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 10, '09:00', 'SCHEDULED');

-- African Elephants - Herbivores
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (4, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 50, '07:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (4, 5, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 15, '12:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (4, 8, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 10, '17:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (5, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 40, '07:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (5, 5, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 12, '12:00', 'COMPLETED');

-- Today's elephant feeding
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (4, 12, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 50, '07:00', 'SCHEDULED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (5, 12, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 40, '07:00', 'SCHEDULED');

-- Giant Pandas - Bamboo specialists
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (6, 11, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 20, '06:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (6, 11, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 18, '14:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (7, 11, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 19, '06:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (7, 11, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 17, '14:00', 'COMPLETED');

-- Today's panda feeding
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (6, 11, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 20, '06:00', 'SCHEDULED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (7, 11, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 19, '06:00', 'SCHEDULED');

-- Brown Bear (Bruno) - Omnivore
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (8, 3, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 5, '10:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (8, 8, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 8, '10:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (8, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 10, '10:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (8, 3, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 5, '10:00', 'SCHEDULED');

-- Kangaroos - Herbivores
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (9, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 4, '08:30', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (9, 5, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2, '16:30', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (10, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 3, '08:30', 'COMPLETED');

-- Penguins - Carnivores (Fish)
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (11, 3, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2, '11:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (11, 4, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 1.5, '15:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (12, 3, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 1.8, '11:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (12, 4, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 1.3, '15:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (11, 3, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 2, '11:00', 'SCHEDULED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (12, 3, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 1.8, '11:00', 'SCHEDULED');

-- Sea Turtle - Herbivore
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (13, 7, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 5, '09:30', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (13, 7, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 5, '09:30', 'SCHEDULED');

-- Chimpanzees - Omnivores
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (14, 9, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 3, '08:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (14, 7, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2, '13:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (15, 9, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 3, '08:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (15, 7, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2, '13:00', 'COMPLETED');

-- Wolves - Carnivores
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (16, 2, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 3.5, '17:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (17, 2, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 2.8, '17:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (16, 2, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 3.5, '17:00', 'SCHEDULED');

-- Giraffe - Herbivore
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (18, 12, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 30, '07:30', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (18, 7, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 10, '14:30', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (18, 12, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 30, '07:30', 'SCHEDULED');

-- Polar Bear - Carnivore
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (19, 3, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 12, '10:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (19, 3, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 12, '10:00', 'SCHEDULED');

-- Dolphin - Carnivore (Fish)
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (20, 3, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 8, '09:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (20, 4, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 6, '15:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (20, 3, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 8, '09:00', 'SCHEDULED');

-- Red Panda - Herbivore
INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (21, 11, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 1, '08:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (21, 9, TO_DATE('2026-01-17', 'YYYY-MM-DD'), 0.5, '14:00', 'COMPLETED');

INSERT INTO FeedingSchedules (animal_id, food_id, feeding_date, quantity_kg, feeding_time, status)
VALUES (21, 11, TO_DATE('2026-01-18', 'YYYY-MM-DD'), 1, '08:00', 'SCHEDULED');

COMMIT;
