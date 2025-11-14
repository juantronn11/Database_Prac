-- ================================================================
-- Pharmacy Management System - Database Schema Creation
-- Part 2: DBMS Schema and Instance Creation
-- ================================================================

-- Create Pharmacy table - Stores information about each VitalScript pharmacy location
CREATE TABLE Pharmacy (
    Pharmacy_Id VARCHAR2(10) PRIMARY KEY,        -- Unique identifier for each pharmacy (e.g., PH001)
    Name VARCHAR2(100) NOT NULL,                 -- Pharmacy name (e.g., VitalScript Pharmacy Austin)
    Business_License VARCHAR2(50) UNIQUE NOT NULL,  -- Business license number (must be unique, required)
    Sales NUMBER(12,2) DEFAULT 0, --(12,2) means 12 digits and 2 decimals:Total sales amount (defaults to 0 if not specified)
    Work_Locations VARCHAR2(200)                 -- Physical address of the pharmacy
);

-- Create People table (superclass) - Stores common information for all people (employees and customers)
CREATE TABLE People (
    SSN CHAR(11) PRIMARY KEY,                    -- Social Security Number - unique identifier (e.g., 123-45-6789)
    Name VARCHAR2(100) NOT NULL,                 -- Person's full name (required field)
    Address VARCHAR2(200),                       -- Home address (optional)
    Contact_Information VARCHAR2(100),           -- Phone number or email (optional)
    Pharmacy_Id VARCHAR2(10),                    -- Which pharmacy this person is associated with (optional)
    CONSTRAINT fk_people_pharmacy FOREIGN KEY (Pharmacy_Id)  -- Foreign key constraint linking to Pharmacy table
        REFERENCES Pharmacy(Pharmacy_Id)         -- Ensures Pharmacy_Id exists in Pharmacy table
);

-- Create Customer table (subclass of People) - Stores additional information specific to customers
CREATE TABLE Customer (
    SSN CHAR(11) PRIMARY KEY,                    -- Links to People table (same SSN)
    Billing VARCHAR2(200),                       -- Payment method (e.g., Credit Card on file)
    Insurance VARCHAR2(200),                     -- Insurance provider and policy number
    Prescription VARCHAR2(500),                  -- List of prescriptions for this customer
    CONSTRAINT fk_customer_people FOREIGN KEY (SSN)  -- Foreign key linking to People table
        REFERENCES People(SSN) ON DELETE CASCADE -- If person is deleted, customer record is also deleted
);

-- Create Employee table (subclass of People) - Stores additional information specific to employees
CREATE TABLE Employee (
    SSN CHAR(11) PRIMARY KEY,                    -- Links to People table (same SSN)
    Work_Location VARCHAR2(100),                 -- Physical work address
    Clearance_Level VARCHAR2(50),                -- Employee authorization level (e.g., Level 4 - Pharmacist)
    Credentials VARCHAR2(200),                   -- Professional licenses and certifications
    CONSTRAINT fk_employee_people FOREIGN KEY (SSN)  -- Foreign key linking to People table
        REFERENCES People(SSN) ON DELETE CASCADE -- If person is deleted, employee record is also deleted
);

-- Create Medications table - Stores information about medications available at pharmacies
CREATE TABLE Medications (
    FDA_Identifier VARCHAR2(20) PRIMARY KEY,     -- FDA-assigned unique identifier for the medication
    Name VARCHAR2(200) NOT NULL,                 -- Medication name and dosage (required)
    Price NUMBER(10,2) NOT NULL CHECK (Price > 0),  -- Price per unit (must be greater than 0)
    Inventory NUMBER(10) DEFAULT 0 CHECK (Inventory >= 0),  -- Quantity in stock (cannot be negative)
    Expiration_Dates DATE,                       -- Expiration date for this medication batch
    Pharmacy_Id VARCHAR2(10),                    -- Which pharmacy stocks this medication
    SSN CHAR(11),                                -- Which customer this medication is prescribed to
    CONSTRAINT fk_medications_pharmacy FOREIGN KEY (Pharmacy_Id)  -- Foreign key linking to Pharmacy table
        REFERENCES Pharmacy(Pharmacy_Id),        -- Ensures Pharmacy_Id exists in Pharmacy table
    CONSTRAINT fk_medications_people FOREIGN KEY (SSN)  -- Foreign key linking to People table
        REFERENCES People(SSN)                   -- Ensures SSN exists in People table
);

-- Sample Data Insertion Section
-- ================================================================

-- Insert Pharmacy data (5 VitalScript locations across San Marcos and Austin, TX)
-- Format: (Pharmacy_Id, Name, Business_License, Sales, Work_Locations)
INSERT INTO Pharmacy VALUES ('PH001', 'VitalScript Pharmacy San Marcos', 'BL-2023-001', 125000.50, '123 Main St, San Marcos, TX');  -- First San Marcos location
INSERT INTO Pharmacy VALUES ('PH002', 'VitalScript Pharmacy Austin', 'BL-2023-002', 98500.75, '456 Oak Ave, Austin, TX');  -- First Austin location
INSERT INTO Pharmacy VALUES ('PH003', 'VitalScript Pharmacy Austin North', 'BL-2023-003', 156000.00, '789 Elm St, Austin, TX');  -- Second Austin location (North)
INSERT INTO Pharmacy VALUES ('PH004', 'VitalScript Pharmacy San Marcos West', 'BL-2023-004', 87250.25, '321 Pine Rd, San Marcos, TX');  -- Second San Marcos location (West)
INSERT INTO Pharmacy VALUES ('PH005', 'VitalScript Pharmacy Austin Central', 'BL-2023-005', 112800.90, '654 Maple Dr, Austin, TX');  -- Third Austin location (Central)

-- Insert People data (10 people total - mix of customers and employees)
-- Format: (SSN, Name, Address, Contact_Information, Pharmacy_Id)
INSERT INTO People VALUES ('123-45-6789', 'John Smith', '100 Park Ave, San Marcos, TX 78666', '512-555-0101', 'PH001');  -- Employee at PH001
INSERT INTO People VALUES ('234-56-7890', 'Sarah Johnson', '200 River Rd, Austin, TX 78701', '512-555-0102', 'PH002');  -- Employee at PH002
INSERT INTO People VALUES ('345-67-8901', 'Michael Davis', '300 Lake Dr, Austin, TX 78701', '512-555-0103', 'PH003');  -- Employee at PH003
INSERT INTO People VALUES ('456-78-9012', 'Emily Wilson', '400 Hill St, San Marcos, TX 78666', '512-555-0104', 'PH004');  -- Employee at PH004
INSERT INTO People VALUES ('567-89-0123', 'David Brown', '500 Valley Ln, Austin, TX 78701', '512-555-0105', 'PH005');  -- Employee at PH005
INSERT INTO People VALUES ('678-90-1234', 'Jessica Martinez', '150 Cedar St, San Marcos, TX 78666', '512-555-0106', NULL);  -- Customer, no pharmacy association
INSERT INTO People Values ('123-45-7865', 'Alice Green', '220 Mill St, San Marcos, TX 78666', '512-555-1239', 'PH004'); --Employee and Customer at PH004
INSERT INTO People VALUES ('789-01-2345', 'Robert Anderson', '250 Birch Ave, Austin, TX 78702', '512-555-0107', NULL);  -- Customer, no pharmacy association
INSERT INTO People VALUES ('890-12-3456', 'Amanda Taylor', '350 Willow Way, San Marcos, TX 78666', '512-555-0108', NULL);  -- Customer, no pharmacy association
INSERT INTO People VALUES ('901-23-4567', 'Christopher Lee', '450 Spruce Ct, Austin, TX 78702', '512-555-0109', NULL);  -- Customer, no pharmacy association
INSERT INTO People VALUES ('012-34-5678', 'Jennifer White', '550 Ash Blvd, Austin, TX 78701', '512-555-0110', NULL);  -- Customer, no pharmacy association

-- Insert Employee data (5 employees - pharmacists and pharmacy technicians)
-- Format: (SSN, Work_Location, Clearance_Level, Credentials)
INSERT INTO Employee VALUES ('123-45-6789', '123 Main St, San Marcos, TX', 'Level 4 - Pharmacist', 'RPh License #TX-12345, PharmD');  -- John Smith - Pharmacist
INSERT INTO Employee VALUES ('234-56-7890', '456 Oak Ave, Austin, TX', 'Level 4 - Pharmacist', 'RPh License #TX-23456, PharmD');  -- Sarah Johnson - Pharmacist
INSERT INTO Employee VALUES ('345-67-8901', '789 Elm St, Austin, TX', 'Level 3 - Senior Technician', 'CPhT Certification #TX-34567');  -- Michael Davis - Senior Technician
INSERT INTO Employee VALUES ('456-78-9012', '321 Pine Rd, San Marcos, TX', 'Level 2 - Pharmacy Technician', 'CPhT Certification #TX-45678');  -- Emily Wilson - Technician
INSERT INTO Employee VALUES ('567-89-0123', '654 Maple Dr, Austin, TX', 'Level 4 - Pharmacist', 'RPh License #TX-56789, PharmD');  -- David Brown - Pharmacist
INSERT INTO Employee VALUES ('123-45-7865', '321 Pine Rd, San Marcos, TX', 'Level 4 - Pharmacist', 'RPh License #TX-67890, PharmD');  -- Alice Green - Pharmacist

-- Insert Customer data (5 customers with their billing, insurance, and prescription information)
-- Format: (SSN, Billing, Insurance, Prescription)
INSERT INTO Customer VALUES ('678-90-1234', 'Credit Card on file', 'Blue Cross Blue Shield - Policy #BC123456', 'Lisinopril 10mg - Rx#001, Metformin 500mg - Rx#002');  -- Jessica Martinez - 2 prescriptions
INSERT INTO Customer VALUES ('789-01-2345', 'Monthly billing', 'UnitedHealthcare - Policy #UH234567', 'Atorvastatin 20mg - Rx#003');  -- Robert Anderson - 1 prescription
INSERT INTO Customer VALUES ('890-12-3456', 'Cash payment', 'Aetna - Policy #AE345678', 'Levothyroxine 50mcg - Rx#004, Omeprazole 20mg - Rx#005');  -- Amanda Taylor - 2 prescriptions
INSERT INTO Customer VALUES ('901-23-4567', 'Debit Card on file', 'Cigna - Policy #CG456789', 'Metoprolol 25mg - Rx#006');  -- Christopher Lee - 1 prescription
INSERT INTO Customer VALUES ('012-34-5678', 'Credit Card on file', 'Humana - Policy #HU567890', 'Amlodipine 5mg - Rx#007, Losartan 50mg - Rx#008');  -- Jennifer White - 2 prescriptions
INSERT INTO Customer Values ('123-45-7865', 'Credit Card on file', 'Blue Cross Blue Shield - Policy #BC987654', 'Hydrochlorothiazide 25mg - Rx#009');  -- Alice Green - 1 prescription

-- Insert Medications data (5 medications at various pharmacy locations)
-- Format: (FDA_Identifier, Name, Price, Inventory, Expiration_Dates, Pharmacy_Id, SSN)
INSERT INTO Medications VALUES ('0093-7466', 'Lisinopril 10mg Tablets', 12.99, 500, TO_DATE('2026-12-31', 'YYYY-MM-DD'), 'PH001', '678-90-1234');  -- Blood pressure medication at PH001 for Jessica Martinez
INSERT INTO Medications VALUES ('0378-1805', 'Metformin 500mg Tablets', 8.50, 750, TO_DATE('2027-06-30', 'YYYY-MM-DD'), 'PH001', '678-90-1234');  -- Diabetes medication at PH001 for Jessica Martinez
INSERT INTO Medications VALUES ('0071-0156', 'Atorvastatin 20mg Tablets', 15.75, 450, TO_DATE('2026-09-15', 'YYYY-MM-DD'), 'PH002', '789-01-2345');  -- Cholesterol medication at PH002 for Robert Anderson
INSERT INTO Medications VALUES ('0074-6267', 'Levothyroxine 50mcg Tablets', 9.25, 600, TO_DATE('2027-03-20', 'YYYY-MM-DD'), 'PH003', '890-12-3456');  -- Thyroid medication at PH003 for Amanda Taylor
INSERT INTO Medications VALUES ('0781-1506', 'Amlodipine 5mg Tablets', 11.50, 525, TO_DATE('2026-11-10', 'YYYY-MM-DD'), 'PH005', '012-34-5678');  -- Blood pressure medication at PH005 for Jennifer White
INSERT INTO Medications VALUES ('0543-1234', 'Hydrochlorothiazide 25mg Tablets', 7.80, 400, TO_DATE('2027-05-25', 'YYYY-MM-DD'), 'PH004', '123-45-7865');  -- Diuretic medication at PH004 for Alice Green

-- Commit all changes - Makes all INSERT statements permanent in the database
COMMIT;

-- Display success message - Confirms that the database was created successfully
SELECT 'Database schema created and populated successfully!' AS Status FROM DUAL;  -- DUAL is Oracle's dummy table for SELECT statements

-- Display row counts for verification - Shows how many records were inserted into each table
SELECT 'Pharmacy' AS TableName, COUNT(*) AS RowCount FROM Pharmacy  -- Count pharmacies (should be 5)
UNION ALL  -- Combines multiple SELECT results into one output
SELECT 'People' AS TableName, COUNT(*) AS RowCount FROM People  -- Count people (should be 10)
UNION ALL
SELECT 'Employee' AS TableName, COUNT(*) AS RowCount FROM Employee  -- Count employees (should be 5)
UNION ALL
SELECT 'Customer' AS TableName, COUNT(*) AS RowCount FROM Customer  -- Count customers (should be 5)
UNION ALL
SELECT 'Medications' AS TableName, COUNT(*) AS RowCount FROM Medications;  -- Count medications (should be 5)
