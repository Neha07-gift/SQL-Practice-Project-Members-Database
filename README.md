**# SQL-Practice-Project-Members-Database**

**Project Overview:**

This project demonstrates fundamental and intermediate SQL concepts using a Members table. It covers:

Database creation
Table creation
Data insertion
Data retrieval
Filtering
Sorting
Aggregate functions
Grouping
String functions
Conditional statements
Update operations
Window functions

This project is ideal for beginners preparing for SQL interviews or learning SQL Server.

**Database Structure:**

Create Members Table
CREATE TABLE Members
(
    AGENT_CODE CHAR(6) PRIMARY KEY,
    AGENT_NAME VARCHAR(40),
    WORKING_AREA VARCHAR(35),
    COMMISSION DECIMAL(10,2),
    PHONE_NO CHAR(15),
    COUNTRY VARCHAR(25)
);
**Description**

The Members table stores information about sales agents.

The INSERT statement populates the table with sample member records.

**Purpose:**

Practice SQL queries
Learn filtering and aggregation
Understand sorting and ranking
SQL Queries Explained

**1. Display All Records**
SELECT *
FROM Members;

Explanation

Returns every column and every row from the Members table.

Output

Complete member details

**2. Display Agent Code and Name**
SELECT AGENT_CODE, AGENT_NAME
FROM Members;

Explanation

Retrieves only the required columns instead of the entire table.

Useful when only specific information is needed.

**3. Display Unique Working Areas**
SELECT DISTINCT WORKING_AREA
FROM Members;

Explanation

DISTINCT removes duplicate values.

Output Example

Bangalore
London
Mumbai
Chennai
New York

**4. Members from Bangalore**
SELECT *
FROM Members
WHERE WORKING_AREA='Bangalore';

Explanation

Uses the WHERE clause to filter records.

Only members working in Bangalore are returned.

**5. Members from London**
SELECT *
FROM Members
WHERE WORKING_AREA='London';

Explanation

Filters records where the working area is London.

**6. Commission Greater than 0.14**
SELECT *
FROM Members
WHERE COMMISSION > 0.14;

Explanation

Returns members earning more than 14% commission.

Uses comparison operator >

**7. Commission Less than 0.14**
SELECT *
FROM Members
WHERE COMMISSION < 0.14;

Explanation

Filters members with lower commission.

Uses comparison operator <

**8. Sort Members by Name**
SELECT *
FROM Members
ORDER BY AGENT_NAME;

Explanation

Sorts records alphabetically.

Default order is Ascending.

**9. Sort Commission in Descending Order**
SELECT *
FROM Members
ORDER BY COMMISSION DESC;

Explanation

Shows members from highest commission to lowest.

**10. Display Top 5 Records**
SELECT TOP 5 *
FROM Members;

Explanation

Returns only the first five rows.

Useful for previewing data.

**11. Count Total Members**
SELECT COUNT(*)
FROM Members;

Explanation

Counts the total number of records.

Uses Aggregate Function:
COUNT()

**12. Maximum Commission**
SELECT MAX(COMMISSION)
FROM Members;

Explanation

Finds the highest commission.

Uses:
MAX()

**13. Average Commission**
SELECT AVG(COMMISSION)
FROM Members;

Explanation

Calculates average commission.

Uses:
AVG()

**14. Count Members by Working Area**
SELECT WORKING_AREA,
COUNT(*)
FROM Members
GROUP BY WORKING_AREA;

Explanation

Groups members based on city.

Displays number of members in every city.

Uses:
GROUP BY
COUNT()

**15. Cities Having More Than One Member**
SELECT WORKING_AREA,
COUNT(*)
FROM Members
GROUP BY WORKING_AREA
HAVING COUNT(*)>1;

Explanation

HAVING filters grouped data.

Returns only cities with more than one member.

Difference

WHERE → filters rows

HAVING → filters groups

**16. Names ending with A**
SELECT *
FROM Members
WHERE AGENT_NAME LIKE 'A%';

Explanation

Returns names ending with "A".

Uses Wildcards
% = any number of characters

**17. Names Containing "an"**
SELECT *
FROM Members
WHERE AGENT_NAME LIKE '%an%';

Explanation

Finds names containing "an" anywhere.

Examples
Anderson
Santakumar

**18. Members Not from Bangalore**
SELECT *
FROM Members
WHERE WORKING_AREA<>'Bangalore';

Explanation

Uses the not equal operator.

**19. Members Not from Bangalore and Mumbai**
SELECT *
FROM Members
WHERE WORKING_AREA NOT IN ('Bangalore','Mumbai');

Explanation

Excludes multiple cities.

Uses
NOT IN

**20. Commission Between 0.13 and 0.14**
SELECT *
FROM Members
WHERE COMMISSION BETWEEN 0.13 AND 0.14;

Explanation

BETWEEN includes both boundary values.

Equivalent to

COMMISSION >=0.13
AND COMMISSION<=0.14

**21. Convert Names to Uppercase**
SELECT UPPER(AGENT_NAME)
FROM Members;

Explanation

Converts all names to uppercase.

Uses
UPPER()

**22. Find Length of Each Name**
SELECT
AGENT_NAME,
LEN(AGENT_NAME)
FROM Members;

Explanation

Returns total characters in every name.

Uses
LEN()

**23. Display First Three Letters**
SELECT
AGENT_NAME,
LEFT(AGENT_NAME,3)
FROM Members;

Explanation

Extracts the first three characters.

Uses
LEFT()

**24. Replace Bangalore with Bengaluru**
SELECT
REPLACE(WORKING_AREA,'Bangalore','Bengaluru')
FROM Members;

Explanation

Temporarily replaces text in the output.

Original table remains unchanged.

Uses
REPLACE()

**25. Update Blank Country Values**
UPDATE Members
SET COUNTRY='India'
WHERE COUNTRY='';

Explanation

Updates empty country fields.

Unlike SELECT, UPDATE permanently modifies data.

**26. Find Duplicate Working Areas**
SELECT
WORKING_AREA,
COUNT(*)
FROM Members
GROUP BY WORKING_AREA
HAVING COUNT(*)>1;

Explanation

Finds cities appearing more than once.

Useful for duplicate analysis.

**27. Commission Status Using CASE**
SELECT
AGENT_CODE,
AGENT_NAME,
CASE
WHEN COMMISSION>=0.15 THEN 'High Commission'
WHEN COMMISSION>=0.13 THEN 'Medium Commission'
ELSE 'Low Commission'
END
FROM Members;

Explanation

CASE works like an IF-ELSE statement.

Classification:

High Commission
Medium Commission
Low Commission

**28. Rank Members**
SELECT *,
RANK() OVER(ORDER BY COMMISSION DESC)
FROM Members;

Explanation

Ranks members based on commission.

Members with equal commission receive the same rank, and the next rank is skipped.

Example

0.15 → Rank 1
0.15 → Rank 1
0.14 → Rank 3

**29. Dense Rank**
SELECT *,
DENSE_RANK() OVER(ORDER BY COMMISSION DESC)
FROM Members;

Explanation

Similar to RANK(), but does not skip rank numbers after ties.

Example

0.15 → Rank 1
0.15 → Rank 1
0.14 → Rank 2

**30. Running Total of Commission**
SELECT
AGENT_NAME,
COMMISSION,
SUM(COMMISSION)
OVER(ORDER BY AGENT_CODE)
FROM Members;

Explanation

Calculates a cumulative (running) total of commissions ordered by AGENT_CODE.

Example:

Agent	Commission	Running Total
A001	0.14	0.14
A002	0.11	0.25
A003	0.13	0.38

This demonstrates the use of the SUM() window function with the OVER clause.

**SQL Concepts Covered:**

Database Creation
Table Creation
INSERT INTO
SELECT
WHERE
DISTINCT
ORDER BY
TOP
Aggregate Functions (COUNT, MAX, AVG)
GROUP BY
HAVING
LIKE
IN / NOT IN
BETWEEN
String Functions (UPPER, LEN, LEFT, REPLACE)
UPDATE
CASE Expression
Window Functions (RANK, DENSE_RANK, SUM OVER)

**Author:**

Neha 
Aspiring Data Analyst | Power BI | Excel | SQL |


