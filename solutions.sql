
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

-- Uppgift 5
SELECT *, CONCAT(account.first_name, ' ', account.last_name) AS name,
    CASE
        WHEN CAST(SUBSTRING(ssn, LENGTH(ssn) - 1, 1) AS UNSIGNED) % 2 = 0 THEN 'female'
        ELSE 'male'
    END AS gender
FROM account;

-- Uppgift 6
DELETE FROM account
    WHERE
        CAST(LEFT(ssn, 2) AS UNSIGNED) < 70
    AND CAST(SUBSTRING(ssn, LENGTH(ssn) - 1, 1) AS UNSIGNED) % 2 = 0;
