-- QUERY 7 --

-- adding new column in table factions named favourite skill id (M, 2021) --
-- Step 1: Add favourite_skill_id column if it does not already exist
ALTER TABLE Factions 
ADD COLUMN favourite_skill_id INT,
ADD CONSTRAINT fk_favourite_skill FOREIGN KEY (favourite_skill_id) REFERENCES Skills(skill_id);


-- updating factions table by adding favourite skills name for faction names --
-- Step 2: Assign Favourite Skills to each faction
UPDATE Factions SET favourite_skill_id = 
    (SELECT skill_ID FROM Skills WHERE SkillName = 'Fireball' LIMIT 1) WHERE FactionName = 'School of Magicians';

UPDATE Factions SET favourite_skill_id = 
    (SELECT skill_ID FROM Skills WHERE SkillName = 'Lunging Strike' LIMIT 1) WHERE FactionName = 'Warriors United';

UPDATE Factions SET favourite_skill_id = 
    (SELECT skill_ID FROM Skills WHERE SkillName = 'Steal' LIMIT 1) WHERE FactionName = 'Rogues Guild';

-- extracting data of favourite skill name and faction name from tables --
SELECT f.FactionName AS 'Faction Name', s.SkillName AS 'Favourite Skill Name'
FROM factions f
JOIN skills s ON f.favourite_skill_id = s.Skill_ID;

/* REFERENCES
M, S. (2021, December 13). Guide to Use Alter Command in SQL | Simplilearn. Simplilearn.com. 
https://www.simplilearn.com/tutorials/sql-tutorial/alter-command-in-sql */

