-- Creation of gameworld schema / database (Kumar, 2024)--
CREATE DATABASE gameworld;

-- using database gameworld --
USE gameworld;

-- faction table creation syntax --
CREATE TABLE factions (
    FactionCode VARCHAR(10) NOT NULL PRIMARY KEY,
    FactionName VARCHAR(55) NOT NULL,
    FactionMotto VARCHAR(50) NOT NULL
);

-- skills table creation syntax --
CREATE TABLE skills (
    Skill_ID INT AUTO_INCREMENT PRIMARY KEY,
    SkillName VARCHAR(55) NOT NULL,
    SkillType VARCHAR(10) NOT NULL
);

-- Locations table creation syntax --
CREATE TABLE Locations (
    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    LocationName VARCHAR(55) NOT NULL,
    RegionCode VARCHAR(10) NOT NULL,
    RegionName VARCHAR(55) NOT NULL,
    RegionType VARCHAR(45) NOT NULL
);

-- NPCs table creation syntax --
CREATE TABLE NPCs (
    NPC_ID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(55) NOT NULL,
    LastName VARCHAR(55) NOT NULL,
    Gender CHAR(1) NOT NULL CHECK (gender IN ('M', 'F')),
    FactionCode CHAR(10),
    FOREIGN KEY (FactionCode) REFERENCES Factions(FactionCode)
);

-- Quests table creation syntax --
CREATE TABLE Quests (
    Quest_ID INT AUTO_INCREMENT PRIMARY KEY,
    QuestName VARCHAR(55) NOT NULL,
    NPC_ID INT,
    Location_ID INT,
    FOREIGN KEY (NPC_ID) REFERENCES NPCs(NPC_ID),
    FOREIGN KEY (Location_ID) REFERENCES Locations(Location_ID)
);

/* REFERENCES
Kumar, A. (2024, June 24). Guide to SQL CREATE TABLE Statement and Table Operations. Analytics Vidhya. 
https://www.analyticsvidhya.com/blog/2024/06/sql-create-table-s */
