-- Inserting values in factions table (Larsen, 2022)--
INSERT INTO Factions (FactionCode, FactionName, FactionMotto) VALUES 
('MAG', 'School of Magicians', 'Always a spell for the job'),
('WAR', 'Warriors United', 'Ready for war!'),
('ROG', 'Rogues Guild', 'Never get caught');

-- Inserting values in skills table --
INSERT INTO Skills (SkillName, SkillType) VALUES 
('Arcane Strom', 'Magic'),
('Fireball', 'Magic'),
('Ice Blast', 'Magic'),
('Thunder Bolt', 'Magic'),
('Water Torrent', 'Magic'),
('Backstab', 'Melee'),
('Cleave', 'Melee'),
('Eye Gouge', 'Melee'),
('Hamstring', 'Melee'),
('Heart Strike', 'Melee'),
('Lunging Strike', 'Melee'),
('Overpower', 'Melee'),
('Sap', 'Npn Lethal'),
('Steal', 'Non Lethal');

-- Inserting values in Locations table --
INSERT INTO Locations (LocationName, RegionCode, RegionName, RegionType) VALUES 
('Warriors HQ', 'ARC', 'Arcanum', 'Large Scale City'),
('The Void', 'HER', 'Herodi', 'Magical Demiplane'),
('Arena Pits', 'ARC', 'Arcanum', 'Large Scale City'),
('Poor Quarter', 'ARC', 'Arcanum', 'Large Scale City'),
('Arcane Capital', 'ARC', 'Arcanum', 'Large Scale City');

-- Inserting values in NPCs table -- 
INSERT INTO NPCs (FirstName, LastName, Gender, FactionCode) VALUES 
('Adelina', 'Dragonscream', 'F', 'MAG'),
('Adelina', 'Dragonscream', 'F', 'WAR'),
('Agaell', 'Clavira', 'F', 'MAG'),
('Alicia', 'Stormmane', 'F', 'WAR'),
('Cara', 'the Menace', 'F', 'ROG'),
('Cara', 'the Menace', 'F', 'WAR'),
('Davis', 'Smokes', 'M', 'ROG'),
('Pikipius', 'Tepewrick', 'M', 'MAG'),
('Pikipius', 'Tepewrick', 'M', 'WAR');

-- Inserting values in Quests table --
INSERT INTO Quests (QuestName, NPC_ID, Location_ID) VALUES 
('Kill the dragon lord: Aegeras', 1, 1),
('Kill the dragon lord: Aegeras', 2, 1),
('Clear the training room of summoned creatures', 3, 2),
('Capture a storm giant', 4, 3),
('Research the blue crystal', 8, 5),
('Research the blue crystal', 9, 5);

/*REFERENCES
Larsen, G. (2022, October 4). The Basics of Inserting Data into a SQL Server Table. Simple Talk. 
https://www.red-gate.com/simple-talk/databases/sql-server/learn/the-basics-of-inserting-data-into-a-sql-server-table/ */