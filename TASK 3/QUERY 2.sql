-- QUERY 2 --

-- Displaying columns of FirstName and LastName from npcs for only Female gender (Rosidi, 2024)--
SELECT distinct FirstName, LastName 
FROM npcs 
WHERE gender ='F';

-- expected output
-- FirstName	LastName
-- Adelina	Dragonscream
-- Agaell	Clavira
-- Alicia	Stormmane
-- Cara	    the Menace 

/*REFERENCES
Rosidi, N. (2024, January 22). An In-Depth Guide to SQL SELECT DISTINCT Statement. Www.stratascratch.com. 
https://www.stratascratch.com/blog/an-in-depth-guide-to-sql-select-distinct-statement/ */