
-- Uppgift 1
CREATE TABLE successful_mission AS
    SELECT * FROM moon_mission WHERE outcome = "Successful";

-- Uppgift 2
ALTER TABLE successful_mission
    ADD PRIMARY KEY (mission_id);

ALTER TABLE successful_mission
    MODIFY mission_id INT NOT NULL AUTO_INCREMENT;

-- Uppgift 3
UPDATE successful_mission
    SET operator = REPLACE(operator, ' ', '')
    WHERE operator IS NOT NULL;

UPDATE moon_mission
    SET operator = REPLACE(operator, ' ', '')
    WHERE operator IS NOT NULL;

-- Uppgift 4
DELETE FROM successful_mission
    WHERE launch_date >= '2010-01-01';