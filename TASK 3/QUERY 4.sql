-- QUERY 4 --

/* extrating Quest name from table quest 
 and first name from npcs for location name = 'arcane capital' (Satish, 2020) */

SELECT distinct q.QuestName AS 'Quest Name', n.FirstName AS 'NPC First Name'
FROM quests q
JOIN npcs n ON q.NPC_ID = n.NPC_ID
JOIN Locations l ON q.Location_ID = l.Location_ID
WHERE l.LocationName = 'Arcane Capital';

/*REFERENCES
Satish, S. (2020, September 9). How to Combine Tables Using Join in SQL. Simplilearn.com. 
https://www.simplilearn.com/tutorials/sql-tutorial/join-in-sql */