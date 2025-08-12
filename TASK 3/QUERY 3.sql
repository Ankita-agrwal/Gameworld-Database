-- QUERY 3 --

/* Extracting Name, Gender and faction Code column from npc 
 in ascending order of FactionName = 'Rogue Guild' */

SELECT FirstName, LastName, Gender, FactionCode 
FROM npcs 
WHERE FactionCode = (SELECT FactionCode FROM factions WHERE FactionName = 'Rogues Guild') 
ORDER BY FirstName asc;
