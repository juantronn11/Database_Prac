-- ================================================================
-- SQL Practice Worksheet - VitalScript Pharmacy Database
-- ================================================================
-- Work through these exercises to practice SQL commands
-- Answer key is at the bottom - try not to peek!
-- ================================================================
-- Worksheet made by ClaudeAI - www.claude.ai
-- ================================================================

-- SECTION 1: BASIC SELECT QUERIES
-- ================================================================

-- Exercise 1.1: Display all columns from the Pharmacy table


-- Exercise 1.2: Display only the Name and Sales columns from Pharmacy


-- Exercise 1.3: Display all medications with their names and prices


-- Exercise 1.4: Show all people's names and addresses



-- SECTION 2: FILTERING WITH WHERE
-- ================================================================

-- Exercise 2.1: Find all pharmacies located in Austin


-- Exercise 2.2: Find all pharmacies with sales greater than $100,000


-- Exercise 2.3: Find the pharmacy with Pharmacy_Id 'PH001'


-- Exercise 2.4: Find all people who live in San Marcos


-- Exercise 2.5: Find all medications that cost less than $10


-- Exercise 2.6: Find medications expiring before January 1, 2027



-- SECTION 3: SORTING WITH ORDER BY
-- ================================================================

-- Exercise 3.1: List all pharmacies ordered by sales (highest to lowest)


-- Exercise 3.2: List all medications ordered by price (lowest to highest)


-- Exercise 3.3: List all people ordered by name alphabetically



-- SECTION 4: AGGREGATE FUNCTIONS
-- ================================================================

-- Exercise 4.1: Count the total number of pharmacies


-- Exercise 4.2: Find the total sales across all VitalScript locations


-- Exercise 4.3: Find the average medication price


-- Exercise 4.4: Find the highest and lowest medication prices


-- Exercise 4.5: Count how many employees work for VitalScript



-- SECTION 5: GROUP BY
-- ================================================================

-- Exercise 5.1: Count how many people are associated with each pharmacy
-- (Hint: Group by Pharmacy_Id)


-- Exercise 5.2: Count employees by their clearance level


-- Exercise 5.3: Find total medication inventory grouped by pharmacy



-- SECTION 6: JOINS - Combining Tables
-- ================================================================

-- Exercise 6.1: Show all employees with their pharmacy name
-- (Join People, Employee, and Pharmacy tables)


-- Exercise 6.2: Show all customers with their associated pharmacy name
-- (Join People, Customer, and Pharmacy tables)


-- Exercise 6.3: Show each medication with the customer's name who uses it
-- (Join Medications and People tables)


-- Exercise 6.4: List all pharmacists (Level 4 clearance) with their pharmacy location
-- (Join People, Employee, and Pharmacy)



-- SECTION 7: SUBQUERIES
-- ================================================================

-- Exercise 7.1: Find the pharmacy with the highest sales
-- (Use a subquery with MAX)


-- Exercise 7.2: Find all medications more expensive than the average price


-- Exercise 7.3: Find all pharmacies that have at least one employee
-- (Use IN with a subquery)



-- SECTION 8: CALCULATIONS
-- ================================================================

-- Exercise 8.1: Calculate total inventory value for each medication
-- (Price * Inventory for each medication)


-- Exercise 8.2: Show pharmacy names with their sales rounded to nearest dollar


-- Exercise 8.3: Calculate what sales would be if they increased by 15%



-- SECTION 9: ADVANCED QUERIES
-- ================================================================

-- Exercise 9.1: Find the most expensive medication and show its name, price, and pharmacy


-- Exercise 9.2: Count how many locations VitalScript has in each city
-- (Hint: Use CASE to extract city from Work_Locations)


-- Exercise 9.3: List all employees and show both their home address and work location


-- Exercise 9.4: Calculate the total value of inventory at each pharmacy
-- (Sum of Price * Inventory grouped by pharmacy)



-- SECTION 10: UPDATE AND DELETE (Be careful - use ROLLBACK if needed!)
-- ================================================================

-- Exercise 10.1: Increase all medication prices by 5%
-- (Don't forget to ROLLBACK after checking the results)


-- Exercise 10.2: Update the sales for 'VitalScript Pharmacy Austin' to 105000


-- Exercise 10.3: View your changes, then rollback
SELECT Name, Sales FROM Pharmacy WHERE Name LIKE '%Austin%';
-- ROLLBACK;


-- ================================================================
-- CHALLENGE EXERCISES
-- ================================================================

-- Challenge 1: Find the pharmacy with the most employees


-- Challenge 2: List customers who have prescriptions for more than one medication
-- (Hint: Look for comma in the Prescription field)


-- Challenge 3: Show each pharmacy's name, total sales, and the percentage of total company sales


-- Challenge 4: Find all employees who work at the same address as their pharmacy


-- Challenge 5: Create a report showing: Pharmacy Name, City, Employee Count, Total Inventory Value



-- ================================================================
-- ANSWER KEY
-- ================================================================
-- Try the exercises above first, then check your answers below!
-- ================================================================

-- SECTION 1 ANSWERS
-- ----------------------------------------------------------------
-- 1.1
-- SELECT * FROM Pharmacy;

-- 1.2
-- SELECT Name, Sales FROM Pharmacy;

-- 1.3
-- SELECT Name, Price FROM Medications;

-- 1.4
-- SELECT Name, Address FROM People;


-- SECTION 2 ANSWERS
-- ----------------------------------------------------------------
-- 2.1
-- SELECT * FROM Pharmacy WHERE Work_Locations LIKE '%Austin%';

-- 2.2
-- SELECT * FROM Pharmacy WHERE Sales > 100000;

-- 2.3
-- SELECT * FROM Pharmacy WHERE Pharmacy_Id = 'PH001';

-- 2.4
-- SELECT * FROM People WHERE Address LIKE '%San Marcos%';

-- 2.5
-- SELECT * FROM Medications WHERE Price < 10;

-- 2.6
-- SELECT * FROM Medications WHERE Expiration_Dates < TO_DATE('2027-01-01', 'YYYY-MM-DD');


-- SECTION 3 ANSWERS
-- ----------------------------------------------------------------
-- 3.1
-- SELECT * FROM Pharmacy ORDER BY Sales DESC;

-- 3.2
-- SELECT * FROM Medications ORDER BY Price ASC;

-- 3.3
-- SELECT * FROM People ORDER BY Name;


-- SECTION 4 ANSWERS
-- ----------------------------------------------------------------
-- 4.1
-- SELECT COUNT(*) FROM Pharmacy;

-- 4.2
-- SELECT SUM(Sales) FROM Pharmacy;

-- 4.3
-- SELECT AVG(Price) FROM Medications;

-- 4.4
-- SELECT MAX(Price) AS Highest_Price, MIN(Price) AS Lowest_Price FROM Medications;

-- 4.5
-- SELECT COUNT(*) FROM Employee;


-- SECTION 5 ANSWERS
-- ----------------------------------------------------------------
-- 5.1
-- SELECT Pharmacy_Id, COUNT(*) AS People_Count
-- FROM People
-- WHERE Pharmacy_Id IS NOT NULL
-- GROUP BY Pharmacy_Id;

-- 5.2
-- SELECT Clearance_Level, COUNT(*) AS Employee_Count
-- FROM Employee
-- GROUP BY Clearance_Level;

-- 5.3
-- SELECT Pharmacy_Id, SUM(Inventory) AS Total_Inventory
-- FROM Medications
-- GROUP BY Pharmacy_Id;


-- SECTION 6 ANSWERS
-- ----------------------------------------------------------------
-- 6.1
-- SELECT p.Name AS Employee_Name, ph.Name AS Pharmacy_Name
-- FROM People p
-- JOIN Employee e ON p.SSN = e.SSN
-- JOIN Pharmacy ph ON p.Pharmacy_Id = ph.Pharmacy_Id;

-- 6.2
-- SELECT p.Name AS Customer_Name, ph.Name AS Pharmacy_Name
-- FROM People p
-- JOIN Customer c ON p.SSN = c.SSN
-- LEFT JOIN Pharmacy ph ON p.Pharmacy_Id = ph.Pharmacy_Id;

-- 6.3
-- SELECT m.Name AS Medication_Name, p.Name AS Customer_Name
-- FROM Medications m
-- JOIN People p ON m.SSN = p.SSN;

-- 6.4
-- SELECT p.Name, ph.Name AS Pharmacy_Name, ph.Work_Locations
-- FROM People p
-- JOIN Employee e ON p.SSN = e.SSN
-- JOIN Pharmacy ph ON p.Pharmacy_Id = ph.Pharmacy_Id
-- WHERE e.Clearance_Level LIKE '%Pharmacist%';


-- SECTION 7 ANSWERS
-- ----------------------------------------------------------------
-- 7.1
-- SELECT * FROM Pharmacy
-- WHERE Sales = (SELECT MAX(Sales) FROM Pharmacy);

-- 7.2
-- SELECT * FROM Medications
-- WHERE Price > (SELECT AVG(Price) FROM Medications);

-- 7.3
-- SELECT * FROM Pharmacy
-- WHERE Pharmacy_Id IN (SELECT DISTINCT Pharmacy_Id FROM People WHERE Pharmacy_Id IS NOT NULL);


-- SECTION 8 ANSWERS
-- ----------------------------------------------------------------
-- 8.1
-- SELECT Name, Price, Inventory, (Price * Inventory) AS Total_Value
-- FROM Medications;

-- 8.2
-- SELECT Name, ROUND(Sales, 0) AS Rounded_Sales
-- FROM Pharmacy;

-- 8.3
-- SELECT Name, Sales, (Sales * 1.15) AS Projected_Sales
-- FROM Pharmacy;


-- SECTION 9 ANSWERS
-- ----------------------------------------------------------------
-- 9.1
-- SELECT m.Name, m.Price, ph.Name AS Pharmacy_Name
-- FROM Medications m
-- JOIN Pharmacy ph ON m.Pharmacy_Id = ph.Pharmacy_Id
-- WHERE m.Price = (SELECT MAX(Price) FROM Medications);

-- 9.2
-- SELECT
--     CASE
--         WHEN Work_Locations LIKE '%San Marcos%' THEN 'San Marcos'
--         WHEN Work_Locations LIKE '%Austin%' THEN 'Austin'
--     END AS City,
--     COUNT(*) AS Location_Count
-- FROM Pharmacy
-- GROUP BY
--     CASE
--         WHEN Work_Locations LIKE '%San Marcos%' THEN 'San Marcos'
--         WHEN Work_Locations LIKE '%Austin%' THEN 'Austin'
--     END;

-- 9.3
-- SELECT p.Name, p.Address AS Home_Address, e.Work_Location
-- FROM People p
-- JOIN Employee e ON p.SSN = e.SSN;

-- 9.4
-- SELECT ph.Name, SUM(m.Price * m.Inventory) AS Total_Inventory_Value
-- FROM Pharmacy ph
-- LEFT JOIN Medications m ON ph.Pharmacy_Id = m.Pharmacy_Id
-- GROUP BY ph.Name;


-- SECTION 10 ANSWERS
-- ----------------------------------------------------------------
-- 10.1
-- UPDATE Medications SET Price = Price * 1.05;
-- SELECT * FROM Medications;
-- ROLLBACK;

-- 10.2
-- UPDATE Pharmacy SET Sales = 105000 WHERE Name = 'VitalScript Pharmacy Austin';
-- SELECT * FROM Pharmacy WHERE Name = 'VitalScript Pharmacy Austin';
-- ROLLBACK;


-- CHALLENGE ANSWERS
-- ----------------------------------------------------------------
-- Challenge 1
-- SELECT ph.Name, COUNT(e.SSN) AS Employee_Count
-- FROM Pharmacy ph
-- LEFT JOIN People p ON ph.Pharmacy_Id = p.Pharmacy_Id
-- LEFT JOIN Employee e ON p.SSN = e.SSN
-- GROUP BY ph.Name
-- ORDER BY Employee_Count DESC;

-- Challenge 2
-- SELECT p.Name, c.Prescription
-- FROM People p
-- JOIN Customer c ON p.SSN = c.SSN
-- WHERE c.Prescription LIKE '%,%';

-- Challenge 3
-- SELECT Name, Sales,
--        ROUND((Sales / (SELECT SUM(Sales) FROM Pharmacy)) * 100, 2) AS Percent_of_Total
-- FROM Pharmacy
-- ORDER BY Sales DESC;

-- Challenge 4
-- SELECT p.Name, p.Address, e.Work_Location
-- FROM People p
-- JOIN Employee e ON p.SSN = e.SSN
-- WHERE p.Address LIKE '%' || SUBSTR(e.Work_Location, 1, 15) || '%';

-- Challenge 5
-- SELECT
--     ph.Name AS Pharmacy_Name,
--     CASE
--         WHEN ph.Work_Locations LIKE '%San Marcos%' THEN 'San Marcos'
--         ELSE 'Austin'
--     END AS City,
--     COUNT(DISTINCT e.SSN) AS Employee_Count,
--     NVL(SUM(m.Price * m.Inventory), 0) AS Total_Inventory_Value
-- FROM Pharmacy ph
-- LEFT JOIN People p ON ph.Pharmacy_Id = p.Pharmacy_Id
-- LEFT JOIN Employee e ON p.SSN = e.SSN
-- LEFT JOIN Medications m ON ph.Pharmacy_Id = m.Pharmacy_Id
-- GROUP BY ph.Name, ph.Work_Locations
-- ORDER BY ph.Name;
