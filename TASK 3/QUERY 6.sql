-- QUERY 6 --

/* displaying location name from locations table 
 and counting number of quests from quest table 
 enabling left join on both tables location id
 grouped by location name (Singh, 2022)*/

SELECT l.LocationName AS 'Location Name', COUNT(q.Quest_ID) AS 'Number of Quests'
FROM Locations l
LEFT JOIN Quests q ON l.Location_ID = q.Location_ID
GROUP BY l.LocationName;

/*REFERENCES
Singh, T. (2022, March 8). SQL GROUP BY - Scaler Topics. Scaler Topics. 
https://www.scaler.com/topics/sql/group-by-in-sql/ */