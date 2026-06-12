-- ================================================================
-- GO WILD WILDLIFE PARK DATABASE
-- Unit 2: Creating Systems to Manage Information
-- ================================================================

-- ================================================================
-- PART 1: CREATE ALL 5 TABLES (as required by brief)
-- ================================================================

-- Table 1: Diet
CREATE TABLE diet (
    diet_id VARCHAR(5) PRIMARY KEY,
    diet_type VARCHAR(20) NOT NULL,
    feeds_per_day INT NOT NULL
);

-- Table 2: Species
CREATE TABLE species (
    species_id VARCHAR(5) PRIMARY KEY,
    species_type VARCHAR(30) NOT NULL,
    species_group VARCHAR(20) NOT NULL,
    lifestyle VARCHAR(20) NOT NULL,
    conservation_status VARCHAR(30) NOT NULL
);

-- Table 3: Keeper
CREATE TABLE keeper (
    keeper_id VARCHAR(5) PRIMARY KEY,
    keeper_name VARCHAR(30) NOT NULL,
    keeper_dob DATE NOT NULL,
    keeper_rank VARCHAR(10) NOT NULL
);

-- Table 4: Enclosure
CREATE TABLE enclosure (
    enclosure_id VARCHAR(5) PRIMARY KEY,
    enclosure_type VARCHAR(20) NOT NULL,
    enclosure_location VARCHAR(10) NOT NULL
);

-- Table 5: Animal (includes primary keys from other tables)
CREATE TABLE animal (
    animal_id VARCHAR(5) PRIMARY KEY,
    animal_name VARCHAR(30) NOT NULL,
    gender VARCHAR(1) NOT NULL,
    year_arrival INT NOT NULL,
    species_id VARCHAR(5),
    diet_id VARCHAR(5),
    keeper_id VARCHAR(5),
    enclosure_id VARCHAR(5),
    FOREIGN KEY (species_id) REFERENCES species(species_id),
    FOREIGN KEY (diet_id) REFERENCES diet(diet_id),
    FOREIGN KEY (keeper_id) REFERENCES keeper(keeper_id),
    FOREIGN KEY (enclosure_id) REFERENCES enclosure(enclosure_id)
);

-- ================================================================
-- PART 2: POPULATE DIET TABLE
-- ================================================================
INSERT INTO diet (diet_id, diet_type, feeds_per_day) VALUES
('D1', 'Omnivore', 6),
('D2', 'Herbivore', 6),
('D3', 'Carnivore', 4);

-- ================================================================
-- PART 3: POPULATE SPECIES TABLE
-- ================================================================
INSERT INTO species (species_id, species_type, species_group, lifestyle, conservation_status) VALUES
('S3', 'Gorilla', 'Mammal', 'Troop', 'Threatened'),
('S4', 'Orang-utan', 'Mammal', 'Solitary', 'Critically Endangered'),
('S6', 'Rhinoceros', 'Mammal', 'Solitary', 'Critically Endangered'),
('S7', 'Crocodile', 'Reptile', 'Social', 'Vulnerable'),
('S8', 'Elephant', 'Mammal', 'Herd', 'Threatened'),
('S9', 'Armadillo', 'Mammal', 'Solitary', 'Endangered'),
('S10', 'Giant Tortoise', 'Reptile', 'Herd', 'Vulnerable'),
('S11', 'Lion', 'Mammal', 'Pride', 'Vulnerable'),
('S12', 'Raccoon', 'Mammal', 'Solitary', 'Least Concern'),
('S13', 'Leopard', 'Mammal', 'Solitary', 'Threatened'),
('S14', 'Chinchilla', 'Mammal', 'Solitary', 'Endangered'),
('S15', 'Tamarin', 'Mammal', 'Troop', 'Critically Endangered'),
('S16', 'Penguin', 'Bird', 'Group', 'Threatened'),
('S17', 'Sea Turtle', 'Reptile', 'Solitary', 'Endangered'),
('S18', 'Sloth', 'Mammal', 'Solitary', 'Endangered'),
('S19', 'Kakapo', 'Bird', 'Solitary', 'Endangered'),
('S20', 'Hippopotamus', 'Mammal', 'Herd', 'Vulnerable');

-- ================================================================
-- PART 4: POPULATE KEEPER TABLE
-- ================================================================
INSERT INTO keeper (keeper_id, keeper_name, keeper_dob, keeper_rank) VALUES
('K1', 'Dave', '1964-06-18', 'Senior'),
('K2', 'Kayden', '1985-01-21', 'Junior'),
('K3', 'Suki', '1998-08-09', 'Standard'),
('K4', 'Temi', '2000-04-16', 'Senior');

-- ================================================================
-- PART 5: POPULATE ENCLOSURE TABLE
-- ================================================================
INSERT INTO enclosure (enclosure_id, enclosure_type, enclosure_location) VALUES
('E1', 'Moat', 'North'),
('E2', 'Glass', 'North'),
('E3', 'Fence', 'South'),
('E4', 'Walled', 'South'),
('E5', 'Pen', 'East');

-- ================================================================
-- PART 6: POPULATE ANIMAL TABLE (ALL DATA FROM YOUR CSV)
-- ================================================================
INSERT INTO animal (animal_id, animal_name, gender, year_arrival, species_id, diet_id, keeper_id, enclosure_id) VALUES
('A3', 'Geoffrey', 'M', 2018, 'S3', 'D1', 'K1', 'E2'),
('A4', 'Oliver', 'M', 2011, 'S4', 'D1', 'K1', 'E1'),
('A6', 'Roger', 'M', 2000, 'S6', 'D2', 'K2', 'E3'),
('A7', 'Clive', 'M', 2013, 'S7', 'D3', 'K2', 'E3'),
('A8', 'Eddie', 'M', 2016, 'S8', 'D2', 'K2', 'E4'),
('A9', 'Arnie', 'M', 2012, 'S9', 'D1', 'K2', 'E5'),
('A10', 'Gavin', 'M', 2015, 'S10', 'D2', 'K2', 'E5'),
('A11', 'Lucy', 'F', 2011, 'S11', 'D3', 'K3', 'E4'),
('A12', 'Robbie', 'M', 2017, 'S12', 'D1', 'K3', 'E5'),
('A13', 'Laura', 'F', 2018, 'S13', 'D3', 'K3', 'E3'),
('A14', 'Casey', 'F', 2013, 'S14', 'D2', 'K3', 'E5'),
('A15', 'Trevor', 'M', 2000, 'S15', 'D1', 'K3', 'E3'),
('A16', 'Polly', 'F', 2017, 'S16', 'D1', 'K4', 'E2'),
('A17', 'Sarah', 'F', 2015, 'S17', 'D1', 'K4', 'E2'),
('A18', 'Stan', 'M', 2018, 'S18', 'D1', 'K4', 'E3'),
('A19', 'Kara', 'F', 2001, 'S19', 'D2', 'K4', 'E4'),
('A20', 'Henry', 'M', 2003, 'S20', 'D2', 'K4', 'E3'),
('A22', 'Eliza', 'F', 2003, 'S8', 'D2', 'K2', 'E4'),
('A23', 'George', 'M', 2000, 'S3', 'D1', 'K1', 'E2'),
('A24', 'Carlos', 'M', 2017, 'S7', 'D3', 'K2', 'E3'),
('A25', 'Lenie', 'F', 2015, 'S11', 'D3', 'K3', 'E4'),
('A26', 'Roberta', 'F', 2018, 'S12', 'D1', 'K3', 'E5'),
('A27', 'Peter', 'M', 2001, 'S16', 'D1', 'K4', 'E2'),
('A28', 'Percy', 'M', 2003, 'S16', 'D1', 'K4', 'E2'),
('A29', 'Petal', 'F', 2003, 'S16', 'D1', 'K4', 'E2'),
('A30', 'Sammie', 'F', 2013, 'S18', 'D1', 'K4', 'E3'),
('A31', 'Lionel', 'M', 2016, 'S11', 'D3', 'K3', 'E4'),
('A32', 'Gertrude', 'F', 2012, 'S3', 'D1', 'K1', 'E2'),
('A33', 'Olive', 'F', 2015, 'S4', 'D1', 'K1', 'E1'),
('A34', 'Ossie', 'M', 2011, 'S4', 'D1', 'K1', 'E1'),
('A35', 'Lena', 'F', 2017, 'S13', 'D3', 'K3', 'E3'),
('A36', 'Rommy', 'F', 2018, 'S6', 'D2', 'K2', 'E3'),
('A37', 'Tulisa', 'F', 2013, 'S15', 'D1', 'K3', 'E3'),
('A38', 'Chrissie', 'F', 2000, 'S7', 'D3', 'K2', 'E3'),
('A39', 'Elsie', 'F', 2017, 'S8', 'D2', 'K2', 'E4'),
('A40', 'Colin', 'M', 2015, 'S7', 'D3', 'K2', 'E3'),
('A41', 'Hattie', 'F', 2018, 'S20', 'D2', 'K4', 'E3'),
('A42', 'Robbie', 'M', 2017, 'S6', 'D2', 'K2', 'E3'),
('A43', 'Luna', 'F', 2018, 'S11', 'D3', 'K3', 'E4'),
('A44', 'Rebbi', 'M', 2013, 'S12', 'D1', 'K3', 'E5'),
('A45', 'Penni', 'F', 2000, 'S16', 'D1', 'K4', 'E2'),
('A46', 'Emmie', 'F', 2000, 'S8', 'D2', 'K2', 'E4'),
('A47', 'Lope', 'M', 2017, 'S13', 'D3', 'K3', 'E3'),
('A48', 'Cressida', 'F', 2015, 'S14', 'D2', 'K3', 'E5'),
('A49', 'Tommy', 'M', 2018, 'S15', 'D1', 'K3', 'E3'),
('A50', 'Gareth', 'M', 2017, 'S3', 'D1', 'K1', 'E2');

-- ================================================================
-- PART 7: VERIFY DATA WAS IMPORTED CORRECTLY
-- ================================================================
SELECT 'Diet Table' AS Table_Name, COUNT(*) AS Records FROM diet
UNION ALL
SELECT 'Species Table', COUNT(*) FROM species
UNION ALL
SELECT 'Keeper Table', COUNT(*) FROM keeper
UNION ALL
SELECT 'Enclosure Table', COUNT(*) FROM enclosure
UNION ALL
SELECT 'Animal Table', COUNT(*) FROM animal;

-- ================================================================
-- PART 8: TASK 3 QUERIES
-- ================================================================

-- QUERY 1: Alphabetical list of keepers (ID, name, rank)
SELECT '=== QUERY 1: Keepers Alphabetical ===' AS '';
SELECT keeper_id, keeper_name, keeper_rank 
FROM keeper 
ORDER BY keeper_name;

-- QUERY 2: Number of animals in each type of enclosure
SELECT '=== QUERY 2: Animals per Enclosure Type ===' AS '';
SELECT enclosure_type, COUNT(animal_id) AS Number_of_Animals
FROM enclosure e
LEFT JOIN animal a ON e.enclosure_id = a.enclosure_id
GROUP BY enclosure_type
ORDER BY Number_of_Animals DESC;

-- QUERY 3: Parameter query for keeper rank (example: Senior)
SELECT '=== QUERY 3: Keepers with Rank "Senior" ===' AS '';
SELECT keeper_name, keeper_dob 
FROM keeper 
WHERE keeper_rank = 'Senior';

-- QUERY 4: Species with more than 3 feeds per day
SELECT '=== QUERY 4: Species with >3 feeds/day ===' AS '';
SELECT DISTINCT s.species_type, d.feeds_per_day
FROM species s
JOIN animal a ON s.species_id = a.species_id
JOIN diet d ON a.diet_id = d.diet_id
WHERE d.feeds_per_day > 3;

-- QUERY 5: Omnivores who are critically endangered
SELECT '=== QUERY 5: Critically Endangered Omnivores ===' AS '';
SELECT a.animal_id, a.year_arrival, a.species_id, a.keeper_id
FROM animal a
JOIN species s ON a.species_id = s.species_id
JOIN diet d ON a.diet_id = d.diet_id
WHERE d.diet_type = 'Omnivore' AND s.conservation_status = 'Critically Endangered';

-- ================================================================
-- PART 9: TASK 4 REPORTS
-- ================================================================

-- Report: Animals supervised by Dave
SELECT '=== Animals supervised by Dave ===' AS '';
SELECT a.animal_id, a.animal_name, s.species_type, e.enclosure_type, e.enclosure_location
FROM animal a
JOIN keeper k ON a.keeper_id = k.keeper_id
JOIN species s ON a.species_id = s.species_id
JOIN enclosure e ON a.enclosure_id = e.enclosure_id
WHERE k.keeper_name = 'Dave';

-- Report: Animals supervised by Temi
SELECT '=== Animals supervised by Temi ===' AS '';
SELECT a.animal_id, a.animal_name, s.species_type, e.enclosure_type, e.enclosure_location
FROM animal a
JOIN keeper k ON a.keeper_id = k.keeper_id
JOIN species s ON a.species_id = s.species_id
JOIN enclosure e ON a.enclosure_id = e.enclosure_id
WHERE k.keeper_name = 'Temi';

-- Report: Group by keeper with animal details
SELECT '=== Animals Grouped by Keeper ===' AS '';
SELECT k.keeper_name, a.animal_id, a.animal_name, s.species_type
FROM keeper k
LEFT JOIN animal a ON k.keeper_id = a.keeper_id
LEFT JOIN species s ON a.species_id = s.species_id
ORDER BY k.keeper_name, a.animal_name;

-- Report: Number of animals per keeper
SELECT '=== Number of Animals per Keeper ===' AS '';
SELECT k.keeper_name, COUNT(a.animal_id) AS Animals_Cared_For
FROM keeper k
LEFT JOIN animal a ON k.keeper_id = a.keeper_id
GROUP BY k.keeper_name;

-- Report: Overall total animals
SELECT '=== TOTAL ANIMALS IN PARK ===' AS '';
SELECT COUNT(*) AS Total_Animals FROM animal;

-- ================================================================
-- END OF DATABASE SYSTEM
-- ================================================================