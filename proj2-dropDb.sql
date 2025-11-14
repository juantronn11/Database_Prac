-- ================================================================
-- Pharmacy Management System - Database Schema Deletion
-- Part 2: Drop All Tables
-- ================================================================

-- IMPORTANT: Tables must be dropped in reverse order of creation to avoid foreign key constraint errors
-- This is because child tables (with foreign keys) must be dropped before parent tables

-- Drop Medications table first - This table has foreign keys to both Pharmacy and People tables
DROP TABLE Medications CASCADE CONSTRAINTS;  -- CASCADE CONSTRAINTS removes all constraints (including foreign keys) before dropping the table

-- Drop Employee table - This is a subclass of People (has foreign key to People table)
DROP TABLE Employee CASCADE CONSTRAINTS;  -- Removes the foreign key relationship to People table and drops the table

-- Drop Customer table - This is a subclass of People (has foreign key to People table)
DROP TABLE Customer CASCADE CONSTRAINTS;  -- Removes the foreign key relationship to People table and drops the table

-- Drop People table - This table has a foreign key to Pharmacy table
DROP TABLE People CASCADE CONSTRAINTS;  -- Removes the foreign key relationship to Pharmacy table and drops the table

-- Drop Pharmacy table last - This is the parent table with no dependencies on other tables
DROP TABLE Pharmacy CASCADE CONSTRAINTS;  -- This table can now be safely dropped since no other tables reference it

-- Display success message - Confirms that all tables were dropped successfully
SELECT 'All tables dropped successfully!' AS Status FROM DUAL;  -- DUAL is Oracle's dummy table for SELECT statements
