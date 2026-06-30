CREATE TABLE Members
(
    AGENT_CODE CHAR(6) PRIMARY KEY,
    AGENT_NAME VARCHAR(40),
    WORKING_AREA VARCHAR(35),
    COMMISSION DECIMAL(10,2),
    PHONE_NO CHAR(15),
    COUNTRY VARCHAR(25)
);

INSERT INTO Members (AGENT_CODE, AGENT_NAME,WORKING_AREA, COMMISSION, PHONE_NO, COUNTRY) Values
 ('A007', 'Ramasundar', 'Bangalore', '0.15', '077-25814763', ''),
 ('A003', 'Alex ', 'London', '0.13', '075-12458969', ''),
 ('A008', 'Alford', 'New York', '0.12', '044-25874365', ''),
 ('A011', 'Ravi Kumar', 'Bangalore', '0.15', '077-45625874', ''),
 ('A010', 'Santakumar', 'Chennai', '0.14', '007-22388644', ''),
 ('A012', 'Lucida', 'San Jose', '0.12', '044-52981425', ''),
 ('A005', 'Anderson', 'Brisban', '0.13', '045-21447739', ''),
 ('A001', 'Subbarao', 'Bangalore', '0.14', '077-12346674', ''),
 ('A002', 'Mukesh', 'Mumbai', '0.11', '029-12358964', ''),
 ('A006', 'McDen', 'London', '0.15', '078-22255588', ''),
 ('A004', 'Ivan', 'Torento', '0.15', '008-22544166', ''),
 ('A009', 'Benjamin', 'Hampshair', '0.11', '008-22536178', '');

 -- Display all records ( Returns every column and every row from the Members table)
 SELECT * FROM Members;

 -- Display Agent code and Agent name (Retrieves only the required columns instead of the entire table)
 SELECT AGENT_CODE, AGENT_NAME
 FROM Members;

 -- Display unique working areas (DISTINCT removes duplicate values)
 SELECT DISTINCT WORKING_AREA
 FROM Members;

 -- Find members from Bangalorem (Uses the WHERE clause to filter records)
 SELECT *
 FROM Members
 WHERE WORKING_AREA = 'Bangalore';

 -- Find members from London (Filters records where the working area is London)
 SELECT *
 FROM Members
 WHERE WORKING_AREA = 'London';

 -- Find members whose commission is greater than 0.14 (Returns members earning more than 14% commission)
 SELECT *
 FROM Members
 WHERE COMMISSION > 0.14;

 -- Find members whose commission is less than 0.14 (Filters members with lower commission)
 SELECT *
 FROM Members
 WHERE COMMISSION < 0.14;

 -- Sort members in ascending order by name (Sorts records alphabetically)
 SELECT *
 FROM Members
 ORDER BY AGENT_NAME;

 -- Sort commission in descending order (Shows members from highest commission to lowest)
 SELECT *
 FROM Members
 ORDER BY COMMISSION Desc;

 -- Display top 5 records (Returns only the first five rows)
 SELECT TOP 5 *
 FROM Members;

 -- Count total members (Counts the total number of records)
 SELECT COUNT(*)AS Totalmembers
 FROM Members;

 -- Find maximum commission (Finds the highest commission)
 SELECT MAX(COMMISSION)AS MaxCommission
 FROM Members;

 -- Find average commission (Calculates average commission)
 SELECT AVG(COMMISSION) AS AvgCommission
 FROM Members;

-- Count members in each working area (Groups members based on city)
SELECT WORKING_AREA,
COUNT(*) AS TotalMembers
FROM Members
GROUP BY WORKING_AREA; 

-- Cities having more than one member (HAVING filters grouped data)
SELECT WORKING_AREA,
COUNT(*) AS TotalMembers
FROM Members
GROUP BY WORKING_AREA
HAVING COUNT(*) > 1;

-- Find names ending with 'A' (Returns names ending with "A")
SELECT * 
FROM Members
WHERE Agent_Name LIKE '%A';

-- Find names containing 'an' (Finds names containing "an" anywhere)
SELECT *
FROM Members
WHERE AGENT_NAME LIKE '%an%';

-- Display members not from Bangalore (Uses the not equal operator)
SELECT *
FROM Members
WHERE WORKING_AREA <> 'Bangalore';

--Display members not from Bangalore and Mumbai (Excludes multiple cities)
SELECT *
FROM Members
WHERE WORKING_AREA NOT IN ('Bangalore','Mumbai'); 

-- Find commission between 0.13 and 0.14 (BETWEEN includes both boundary values)
SELECT *
FROM Members
WHERE COMMISSION BETWEEN 0.13 AND 0.14;

-- Display members name in uppercase (Converts all names to uppercase)
SELECT UPPER(AGENT_NAME) AS AgentName
FROM Members;

-- Length of each name (Returns total characters in every name)
SELECT AGENT_NAME,
LEN(AGENT_NAME) AS NameLength
FROM Members;

-- Find 3 letters of each name (Extracts the first three characters)
SELECT AGENT_NAME,
LEFT(AGENT_NAME,3) AS FirstThreeLetters
FROM Members;

-- Replace working area bangalore with bengaluru (Temporarily replaces text in the output)
SELECT REPLACE(WORKING_AREA,'Bangalore','Bengaluru')
FROM Members;

-- Fill all blanks country with India  (Updates empty country fields)
UPDATE Members
SET COUNTRY='India'
WHERE COUNTRY='';

-- Find duplicate working areas (Finds cities appearing more than once)
SELECT WORKING_AREA,
COUNT(*) AS Total
FROM Members
GROUP BY WORKING_AREA
HAVING COUNT(*)>1;

-- Display members code and a status using CASE (CASE works like an IF-ELSE statement)
SELECT AGENT_CODE,
AGENT_NAME,
CASE
    WHEN COMMISSION >= 0.15 THEN 'High Commission'
    WHEN COMMISSION >= 0.13 THEN 'Medium Commission'
    ELSE 'Low Commission'
END AS CommissionStatus
FROM Members;

-- Rank members by commission (Members with equal commission receive the same rank, and the next rank is skipped)
SELECT *,
RANK() OVER(ORDER BY COMMISSION DESC) AS RankNo
FROM Members;

-- Similar to RANK(), but does not skip rank numbers after ties
SELECT *,
DENSE_RANK() OVER(ORDER BY COMMISSION DESC) AS DenseRank 
FROM Members;

-- Running total of commission (Calculates a cumulative (running) total of commissions ordered by AGENT_CODE)
SELECT
AGENT_NAME,
COMMISSION,
SUM(COMMISSION) OVER(ORDER BY AGENT_CODE) AS RunningTotal
FROM Members;