-- QUERY 5 -- 

/* extracting quest name from quest table 
 and first name from npcs table 
 for faction name "warriors united" and region type "large scale city" */

SELECT distinct q.QuestName AS 'Quest Name', n.FirstName AS 'NPC First Name'
FROM Quests q
JOIN NPCs n ON q.NPC_ID = n.NPC_ID
JOIN Locations l ON q.Location_ID = l.Location_ID
JOIN Factions f ON n.FactionCode = f.FactionCode
WHERE f.FactionName = 'Warriors United' AND l.RegionType = 'Large Scale City';