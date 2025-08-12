-- QUERY 8 --

-- dropping check for gender from npcs table --
ALTER TABLE NPCs DROP CHECK npcs_chk_1;

-- modifying npcs table column gender datatype from char(1) to char(10) --
ALTER TABLE NPCs MODIFY COLUMN gender CHAR(10);

-- updating data of gender column --
UPDATE NPCs SET gender = 'Male' WHERE gender = 'M';
UPDATE NPCs SET gender = 'Female' WHERE gender = 'F';

-- extracting full name and gender from npcs table
SELECT distinct FirstName, LastName, Gender FROM npcs;