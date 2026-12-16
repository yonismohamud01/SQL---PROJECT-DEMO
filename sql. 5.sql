-- ==========================================
-- CREATE DATABASE RETAIL_ECOMERCE
-- ==========================================
-- USE RETAIL_ECOMERCE;

-- ==========================================
-- TABLE 1: DEPARTMENTS
-- ==========================================
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY,
    DepartmentName VARCHAR(100) NOT NULL,
    DepartmentManager VARCHAR(100),
    Location VARCHAR(100),
    AnnualBudget DECIMAL(15,2),
    CreatedAt DATE
);
-- ==========================================
-- TABLE 2: EMPLOYEES
-- ==========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(30),
    Gender VARCHAR(20),
    JobTitle VARCHAR(100),
    DepartmentID INT,
    ManagerID INT,
    HireDate DATE,
    Salary DECIMAL(12,2),
    EmploymentStatus VARCHAR(30),
    EmergencyContact VARCHAR(30),

    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID),

    FOREIGN KEY (ManagerID)
        REFERENCES Employees(EmployeeID)
);

-- ==========================================
-- TABLE 3: CUSTOMERS
-- ==========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(30),
    City VARCHAR(100),
    Country VARCHAR(100),
    CustomerType VARCHAR(50),
    RegistrationDate DATE,
    CustomerStatus VARCHAR(30),
    CreditLimit DECIMAL(12,2)
);


-- ==========================================
-- INSERT DEPARTMENT
-- ==========================================

INSERT INTO Departments
(DepartmentName, DepartmentManager, Location, AnnualBudget, CreatedAt)
VALUES
('Executive', 'James Anderson', 'New York', 850000, '2018-01-10'),
('Sales', 'Michael Brown', 'New York', 650000, '2018-02-15'),
('Marketing', 'Sarah Wilson', 'Chicago', 480000, '2018-03-20'),
('Finance', 'David Miller', 'New York', 550000, '2018-04-05'),
('Human Resources', 'Emily Davis', 'Chicago', 320000, '2018-05-12'),
('IT', 'Daniel Taylor', 'Boston', 720000, '2018-06-18'),
('Operations', 'Robert Thomas', 'Dallas', 900000, '2018-07-22'),
('Customer Service', 'Jennifer White', 'Dallas', 400000, '2018-08-14'),
('Inventory', 'William Harris', 'Houston', 520000, '2018-09-09'),
('Logistics', 'Jessica Martin', 'Houston', 610000, '2018-10-25');


-- ==========================================================
-- INSERT EMPLOYEE
-- ==========================================================

INSERT INTO Employees
(FirstName, LastName, Email, Phone, Gender, JobTitle,
 DepartmentID, ManagerID, HireDate, Salary,
 EmploymentStatus, EmergencyContact)
VALUES
('James', 'Anderson', 'james.anderson@retailco.com', '2125550101', 'Male', 'CEO', 1, NULL, '2018-01-15', 150000, 'Active', '2125551101'),
('Michael', 'Brown', 'michael.brown@retailco.com', '2125550102', 'Male', 'Sales Manager', 2, 1, '2018-02-20', 95000, 'Active', '2125551102'),
('Sarah', 'Wilson', 'sarah.wilson@retailco.com', '3125550103', 'Female', 'Marketing Manager', 3, 1, '2018-03-25', 90000, 'Active', '3125551103'),
('David', 'Miller', 'david.miller@retailco.com', '2125550104', 'Male', 'Finance Manager', 4, 1, '2018-04-10', 98000, 'Active', '2125551104'),
('Emily', 'Davis', 'emily.davis@retailco.com', '3125550105', 'Female', 'HR Manager', 5, 1, '2018-05-15', 85000, 'Active', '3125551105'),
('Daniel', 'Taylor', 'daniel.taylor@retailco.com', '6175550106', 'Male', 'IT Manager', 6, 1, '2018-06-20', 105000, 'Active', '6175551106'),
('Robert', 'Thomas', 'robert.thomas@retailco.com', '2145550107', 'Male', 'Operations Manager', 7, 1, '2018-07-25', 100000, 'Active', '2145551107'),
('Jennifer', 'White', 'jennifer.white@retailco.com', '2145550108', 'Female', 'Customer Service Manager', 8, 1, '2018-08-15', 82000, 'Active', '2145551108'),
('William', 'Harris', 'william.harris@retailco.com', '7135550109', 'Male', 'Inventory Manager', 9, 1, '2018-09-10', 88000, 'Active', '7135551109'),
('Jessica', 'Martin', 'jessica.martin@retailco.com', '7135550110', 'Female', 'Logistics Manager', 10, 1, '2018-10-26', 92000, 'Active', '7135551110');

-- SECOND: INSERT 40 EMPLOYEES

INSERT INTO Employees
(FirstName, LastName, Email, Phone, Gender, JobTitle,
 DepartmentID, ManagerID, HireDate, Salary,
 EmploymentStatus, EmergencyContact)
VALUES
('John', 'Smith', 'john.smith@retailco.com', '2125550111', 'Male', 'Sales Executive', 2, 2, '2019-01-10', 58000, 'Active', '2125551111'),
('Emma', 'Johnson', 'emma.johnson@retailco.com', '2125550112', 'Female', 'Sales Representative', 2, 2, '2019-02-15', 52000, 'Active', '2125551112'),
('Noah', 'Williams', 'noah.williams@retailco.com', '2125550113', 'Male', 'Sales Analyst', 2, 2, '2020-03-12', 61000, 'Active', '2125551113'),
('Olivia', 'Jones', 'olivia.jones@retailco.com', '2125550114', 'Female', 'Sales Representative', 2, 2, '2021-04-20', 49000, 'Active', '2125551114'),
('Liam', 'Garcia', 'liam.garcia@retailco.com', '2125550115', 'Male', 'Account Executive', 2, 2, '2022-05-18', 63000, 'Active', '2125551115'),

('Ava', 'Martinez', 'ava.martinez@retailco.com', '3125550116', 'Female', 'Marketing Specialist', 3, 3, '2019-02-11', 57000, 'Active', '3125551116'),
('Ethan', 'Robinson', 'ethan.robinson@retailco.com', '3125550117', 'Male', 'SEO Specialist', 3, 3, '2020-04-16', 55000, 'Active', '3125551117'),
('Sophia', 'Clark', 'sophia.clark@retailco.com', '3125550118', 'Female', 'Content Creator', 3, 3, '2021-06-21', 51000, 'Active', '3125551118'),
('Mason', 'Rodriguez', 'mason.rodriguez@retailco.com', '3125550119', 'Male', 'Marketing Analyst', 3, 3, '2022-08-14', 62000, 'Active', '3125551119'),

('Isabella', 'Lewis', 'isabella.lewis@retailco.com', '2125550120', 'Female', 'Accountant', 4, 4, '2019-03-15', 65000, 'Active', '2125551120'),
('Lucas', 'Lee', 'lucas.lee@retailco.com', '2125550121', 'Male', 'Financial Analyst', 4, 4, '2020-05-20', 72000, 'Active', '2125551121'),
('Mia', 'Walker', 'mia.walker@retailco.com', '2125550122', 'Female', 'Accounts Payable Specialist', 4, 4, '2021-07-25', 55000, 'Active', '2125551122'),
('Logan', 'Hall', 'logan.hall@retailco.com', '2125550123', 'Male', 'Accounts Receivable Specialist', 4, 4, '2022-09-10', 56000, 'Active', '2125551123'),

('Charlotte', 'Allen', 'charlotte.allen@retailco.com', '3125550124', 'Female', 'HR Specialist', 5, 5, '2019-04-10', 54000, 'Active', '3125551124'),
('Oliver', 'Young', 'oliver.young@retailco.com', '3125550125', 'Male', 'Recruiter', 5, 5, '2020-06-15', 58000, 'Active', '3125551125'),
('Amelia', 'King', 'amelia.king@retailco.com', '3125550126', 'Female', 'Payroll Specialist', 5, 5, '2021-08-20', 61000, 'Active', '3125551126'),
('Elijah', 'Wright', 'elijah.wright@retailco.com', '3125550127', 'Male', 'HR Coordinator', 5, 5, '2022-10-25', 48000, 'Active', '3125551127'),

('Harper', 'Scott', 'harper.scott@retailco.com', '6175550128', 'Female', 'Software Developer', 6, 6, '2019-05-15', 85000, 'Active', '6175551128'),
('James', 'Green', 'james.green@retailco.com', '6175550129', 'Male', 'Database Administrator', 6, 6, '2020-07-20', 90000, 'Active', '6175551129'),
('Evelyn', 'Baker', 'evelyn.baker@retailco.com', '6175550130', 'Female', 'IT Support Specialist', 6, 6, '2021-09-25', 58000, 'Active', '6175551130'),
('Benjamin', 'Adams', 'benjamin.adams@retailco.com', '6175550131', 'Male', 'Data Analyst', 6, 6, '2022-11-10', 78000, 'Active', '6175551131'),

('Abigail', 'Nelson', 'abigail.nelson@retailco.com', '2145550132', 'Female', 'Operations Analyst', 7, 7, '2019-06-10', 68000, 'Active', '2145551132'),
('Henry', 'Carter', 'henry.carter@retailco.com', '2145550133', 'Male', 'Operations Supervisor', 7, 7, '2020-08-15', 72000, 'Active', '2145551133'),
('Ella', 'Mitchell', 'ella.mitchell@retailco.com', '2145550134', 'Female', 'Process Coordinator', 7, 7, '2021-10-20', 55000, 'Active', '2145551134'),
('Alexander', 'Perez', 'alexander.perez@retailco.com', '2145550135', 'Male', 'Operations Specialist', 7, 7, '2022-12-05', 59000, 'Active', '2145551135'),

('Scarlett', 'Roberts', 'scarlett.roberts@retailco.com', '2145550136', 'Female', 'Customer Service Agent', 8, 8, '2019-07-15', 42000, 'Active', '2145551136'),
('Daniel', 'Turner', 'daniel.turner@retailco.com', '2145550137', 'Male', 'Customer Support Agent', 8, 8, '2020-09-20', 44000, 'Active', '2145551137'),
('Grace', 'Phillips', 'grace.phillips@retailco.com', '2145550138', 'Female', 'Customer Experience Analyst', 8, 8, '2021-11-25', 57000, 'Active', '2145551138'),
('Matthew', 'Campbell', 'matthew.campbell@retailco.com', '2145550139', 'Male', 'Customer Service Agent', 8, 8, '2023-01-10', 41000, 'Active', '2145551139'),

('Chloe', 'Parker', 'chloe.parker@retailco.com', '7135550140', 'Female', 'Inventory Analyst', 9, 9, '2019-08-10', 62000, 'Active', '7135551140'),
('Sebastian', 'Evans', 'sebastian.evans@retailco.com', '7135550141', 'Male', 'Stock Controller', 9, 9, '2020-10-15', 48000, 'Active', '7135551141'),
('Victoria', 'Edwards', 'victoria.edwards@retailco.com', '7135550142', 'Female', 'Inventory Specialist', 9, 9, '2021-12-20', 51000, 'Active', '7135551142'),
('Jack', 'Collins', 'jack.collins@retailco.com', '7135550143', 'Male', 'Warehouse Coordinator', 9, 9, '2023-02-05', 47000, 'Active', '7135551143'),

('Riley', 'Stewart', 'riley.stewart@retailco.com', '7135550144', 'Female', 'Logistics Analyst', 10, 10, '2019-09-15', 65000, 'Active', '7135551144'),
('Owen', 'Sanchez', 'owen.sanchez@retailco.com', '7135550145', 'Male', 'Transport Coordinator', 10, 10, '2020-11-20', 55000, 'Active', '7135551145'),
('Lily', 'Morris', 'lily.morris@retailco.com', '7135550146', 'Female', 'Shipping Coordinator', 10, 10, '2022-01-25', 52000, 'Active', '7135551146'),
('Wyatt', 'Rogers', 'wyatt.rogers@retailco.com', '7135550147', 'Male', 'Logistics Specialist', 10, 10, '2023-03-10', 49000, 'Active', '7135551147');


-- ======================================================
-- INSERT CUSTOMERS
-- ======================================================

INSERT INTO Customers
(FirstName, LastName, Email, Phone, City, Country,
 CustomerType, RegistrationDate, CustomerStatus, CreditLimit)
VALUES
('Oliver', 'Smith', 'oliver.smith@gmail.com', '2125551001', 'New York', 'USA', 'Retail', '2022-01-10', 'Active', 1500),
('Emma', 'Johnson', 'emma.johnson@gmail.com', '3125551002', 'Chicago', 'USA', 'Wholesale', '2022-02-15', 'Active', 10000),
('Liam', 'Brown', 'liam.brown@gmail.com', '6175551003', 'Boston', 'USA', 'Retail', '2022-03-20', 'Active', 2000),
('Ava', 'Davis', 'ava.davis@gmail.com', '2145551004', 'Dallas', 'USA', 'VIP', '2022-04-25', 'Active', 15000),
('Noah', 'Wilson', 'noah.wilson@gmail.com', '7135551005', 'Houston', 'USA', 'Retail', '2022-05-10', 'Active', 1200),
('Sophia', 'Miller', 'sophia.miller@gmail.com', '3055551006', 'Miami', 'USA', 'Wholesale', '2022-06-15', 'Active', 8000),
('Ethan', 'Taylor', 'ethan.taylor@gmail.com', '2065551007', 'Seattle', 'USA', 'Retail', '2022-07-20', 'Active', 1800),
('Isabella', 'Anderson', 'isabella.anderson@gmail.com', '4045551008', 'Atlanta', 'USA', 'VIP', '2022-08-25', 'Active', 12000),
('Lucas', 'Thomas', 'lucas.thomas@gmail.com', '6025551009', 'Phoenix', 'USA', 'Retail', '2022-09-10', 'Active', 1000),
('Mia', 'Jackson', 'mia.jackson@gmail.com', '3035551010', 'Denver', 'USA', 'Wholesale', '2022-10-15', 'Active', 7500),

('James', 'White', 'james.white@gmail.com', '2125551011', 'New York', 'USA', 'Retail', '2022-11-20', 'Active', 1500),
('Charlotte', 'Harris', 'charlotte.harris@gmail.com', '3125551012', 'Chicago', 'USA', 'VIP', '2022-12-25', 'Active', 14000),
('Benjamin', 'Martin', 'benjamin.martin@gmail.com', '6175551013', 'Boston', 'USA', 'Retail', '2023-01-10', 'Active', 2500),
('Amelia', 'Thompson', 'amelia.thompson@gmail.com', '2145551014', 'Dallas', 'USA', 'Wholesale', '2023-02-15', 'Active', 9000),
('Henry', 'Garcia', 'henry.garcia@gmail.com', '7135551015', 'Houston', 'USA', 'Retail', '2023-03-20', 'Active', 1800),
('Harper', 'Martinez', 'harper.martinez@gmail.com', '3055551016', 'Miami', 'USA', 'VIP', '2023-04-25', 'Active', 16000),
('Alexander', 'Robinson', 'alexander.robinson@gmail.com', '2065551017', 'Seattle', 'USA', 'Retail', '2023-05-10', 'Active', 2200),
('Evelyn', 'Clark', 'evelyn.clark@gmail.com', '4045551018', 'Atlanta', 'USA', 'Wholesale', '2023-06-15', 'Active', 8500),
('Daniel', 'Rodriguez', 'daniel.rodriguez@gmail.com', '6025551019', 'Phoenix', 'USA', 'Retail', '2023-07-20', 'Active', 1300),
('Abigail', 'Lewis', 'abigail.lewis@gmail.com', '3035551020', 'Denver', 'USA', 'VIP', '2023-08-25', 'Active', 13000),

('Matthew', 'Lee', 'matthew.lee@gmail.com', '2125551021', 'New York', 'USA', 'Retail', '2023-09-10', 'Active', 1600),
('Ella', 'Walker', 'ella.walker@gmail.com', '3125551022', 'Chicago', 'USA', 'Wholesale', '2023-10-15', 'Active', 9500),
('David', 'Hall', 'david.hall@gmail.com', '6175551023', 'Boston', 'USA', 'Retail', '2023-11-20', 'Active', 2100),
('Scarlett', 'Allen', 'scarlett.allen@gmail.com', '2145551024', 'Dallas', 'USA', 'VIP', '2023-12-25', 'Active', 14500),
('Joseph', 'Young', 'joseph.young@gmail.com', '7135551025', 'Houston', 'USA', 'Retail', '2024-01-10', 'Active', 1700),
('Grace', 'King', 'grace.king@gmail.com', '3055551026', 'Miami', 'USA', 'Wholesale', '2024-02-15', 'Active', 8200),
('Samuel', 'Wright', 'samuel.wright@gmail.com', '2065551027', 'Seattle', 'USA', 'Retail', '2024-03-20', 'Active', 1900),
('Chloe', 'Scott', 'chloe.scott@gmail.com', '4045551028', 'Atlanta', 'USA', 'VIP', '2024-04-25', 'Active', 15500),
('Owen', 'Green', 'owen.green@gmail.com', '6025551029', 'Phoenix', 'USA', 'Retail', '2024-05-10', 'Active', 1400),
('Victoria', 'Adams', 'victoria.adams@gmail.com', '3035551030', 'Denver', 'USA', 'Wholesale', '2024-06-15', 'Active', 8800),

('Wyatt', 'Baker', 'wyatt.baker@gmail.com', '2125551031', 'New York', 'USA', 'Retail', '2024-07-20', 'Active', 2000),
('Lily', 'Nelson', 'lily.nelson@gmail.com', '3125551032', 'Chicago', 'USA', 'VIP', '2024-08-25', 'Active', 17000),
('John', 'Carter', 'john.carter@gmail.com', '6175551033', 'Boston', 'USA', 'Retail', '2024-09-10', 'Active', 1500),
('Riley', 'Mitchell', 'riley.mitchell@gmail.com', '2145551034', 'Dallas', 'USA', 'Wholesale', '2024-10-15', 'Active', 9200),
('Jack', 'Perez', 'jack.perez@gmail.com', '7135551035', 'Houston', 'USA', 'Retail', '2024-11-20', 'Active', 2300),
('Zoey', 'Roberts', 'zoey.roberts@gmail.com', '3055551036', 'Miami', 'USA', 'VIP', '2024-12-25', 'Active', 18000),
('Leo', 'Turner', 'leo.turner@gmail.com', '2065551037', 'Seattle', 'USA', 'Retail', '2025-01-10', 'Active', 1900),
('Nora', 'Phillips', 'nora.phillips@gmail.com', '4045551038', 'Atlanta', 'USA', 'Wholesale', '2025-02-15', 'Active', 7800),
('Julian', 'Campbell', 'julian.campbell@gmail.com', '6025551039', 'Phoenix', 'USA', 'Retail', '2025-03-20', 'Active', 1600),
('Hannah', 'Parker', 'hannah.parker@gmail.com', '3035551040', 'Denver', 'USA', 'VIP', '2025-04-25', 'Active', 13500),

('Isaac', 'Evans', 'isaac.evans@gmail.com', '2125551041', 'New York', 'USA', 'Retail', '2025-05-10', 'Active', 1800),
('Layla', 'Edwards', 'layla.edwards@gmail.com', '3125551042', 'Chicago', 'USA', 'Wholesale', '2025-06-15', 'Active', 11000),
('Gabriel', 'Collins', 'gabriel.collins@gmail.com', '6175551043', 'Boston', 'USA', 'Retail', '2025-07-20', 'Active', 2200),
('Aria', 'Stewart', 'aria.stewart@gmail.com', '2145551044', 'Dallas', 'USA', 'VIP', '2025-08-25', 'Active', 16000),
('Anthony', 'Sanchez', 'anthony.sanchez@gmail.com', '7135551045', 'Houston', 'USA', 'Retail', '2025-09-10', 'Active', 1400),
('Ellie', 'Morris', 'ellie.morris@gmail.com', '3055551046', 'Miami', 'USA', 'Wholesale', '2025-10-15', 'Active', 8900),
('Dylan', 'Rogers', 'dylan.rogers@gmail.com', '2065551047', 'Seattle', 'USA', 'Retail', '2025-11-20', 'Active', 2000),
('Stella', 'Reed', 'stella.reed@gmail.com', '4045551048', 'Atlanta', 'USA', 'VIP', '2025-12-25', 'Active', 19000),
('Christopher', 'Cook', 'christopher.cook@gmail.com', '6025551049', 'Phoenix', 'USA', 'Retail', '2026-01-10', 'Active', 1700),
('Lucy', 'Morgan', 'lucy.morgan@gmail.com', '3035551050', 'Denver', 'USA', 'Wholesale', '2026-02-15', 'Active', 9700),

('Andrew', 'Bell', 'andrew.bell@gmail.com', '2125551051', 'New York', 'USA', 'Retail', '2026-03-20', 'Active', 2100),
('Paisley', 'Murphy', 'paisley.murphy@gmail.com', '3125551052', 'Chicago', 'USA', 'VIP', '2026-04-25', 'Active', 14500),
('Joshua', 'Bailey', 'joshua.bailey@gmail.com', '6175551053', 'Boston', 'USA', 'Retail', '2026-05-10', 'Active', 1500),
('Violet', 'Rivera', 'violet.rivera@gmail.com', '2145551054', 'Dallas', 'USA', 'Wholesale', '2026-06-15', 'Active', 9200),
('Nathan', 'Cooper', 'nathan.cooper@gmail.com', '7135551055', 'Houston', 'USA', 'Retail', '2026-07-20', 'Active', 2300),
('Aurora', 'Richardson', 'aurora.richardson@gmail.com', '3055551056', 'Miami', 'USA', 'VIP', '2026-08-25', 'Active', 17500),
('Ryan', 'Cox', 'ryan.cox@gmail.com', '2065551057', 'Seattle', 'USA', 'Retail', '2026-09-10', 'Active', 1900),
('Savannah', 'Howard', 'savannah.howard@gmail.com', '4045551058', 'Atlanta', 'USA', 'Wholesale', '2026-09-15', 'Active', 8400),
('Caleb', 'Ward', 'caleb.ward@gmail.com', '6025551059', 'Phoenix', 'USA', 'Retail', '2026-09-20', 'Active', 1600),
('Penelope', 'Torres', 'penelope.torres@gmail.com', '3035551060', 'Denver', 'USA', 'VIP', '2026-09-25', 'Active', 15500),

('Aaron', 'Peterson', 'aaron.peterson@gmail.com', '2125551061', 'New York', 'USA', 'Retail', '2026-10-01', 'Active', 1800),
('Madison', 'Gray', 'madison.gray@gmail.com', '3125551062', 'Chicago', 'USA', 'Wholesale', '2026-10-02', 'Active', 10500),
('Thomas', 'Ramirez', 'thomas.ramirez@gmail.com', '6175551063', 'Boston', 'USA', 'Retail', '2026-10-03', 'Active', 2000),
('Bella', 'James', 'bella.james@gmail.com', '2145551064', 'Dallas', 'USA', 'VIP', '2026-10-04', 'Active', 16000),
('Charles', 'Watson', 'charles.watson@gmail.com', '7135551065', 'Houston', 'USA', 'Retail', '2026-10-05', 'Active', 1700),
('Skylar', 'Brooks', 'skylar.brooks@gmail.com', '3055551066', 'Miami', 'USA', 'Wholesale', '2026-10-06', 'Active', 9200),
('Christian', 'Kelly', 'christian.kelly@gmail.com', '2065551067', 'Seattle', 'USA', 'Retail', '2026-10-07', 'Active', 2100),
('Everly', 'Sanders', 'everly.sanders@gmail.com', '4045551068', 'Atlanta', 'USA', 'VIP', '2026-10-08', 'Active', 18000),
('Jonathan', 'Price', 'jonathan.price@gmail.com', '6025551069', 'Phoenix', 'USA', 'Retail', '2026-10-09', 'Active', 1500),
('Caroline', 'Bennett', 'caroline.bennett@gmail.com', '3035551070', 'Denver', 'USA', 'Wholesale', '2026-10-10', 'Active', 8700),

('Dominic', 'Wood', 'dominic.wood@gmail.com', '2125551071', 'New York', 'USA', 'Retail', '2026-10-11', 'Active', 1900),
('Genesis', 'Barnes', 'genesis.barnes@gmail.com', '3125551072', 'Chicago', 'USA', 'VIP', '2026-10-12', 'Active', 14000),
('Jaxon', 'Ross', 'jaxon.ross@gmail.com', '6175551073', 'Boston', 'USA', 'Retail', '2026-10-13', 'Active', 2200),
('Naomi', 'Henderson', 'naomi.henderson@gmail.com', '2145551074', 'Dallas', 'USA', 'Wholesale', '2026-10-14', 'Active', 9800),
('Adrian', 'Coleman', 'adrian.coleman@gmail.com', '7135551075', 'Houston', 'USA', 'Retail', '2026-10-15', 'Active', 1600),
('Alice', 'Jenkins', 'alice.jenkins@gmail.com', '3055551076', 'Miami', 'USA', 'VIP', '2026-10-16', 'Active', 16500),
('Easton', 'Perry', 'easton.perry@gmail.com', '2065551077', 'Seattle', 'USA', 'Retail', '2026-10-17', 'Active', 2000),
('Sadie', 'Powell', 'sadie.powell@gmail.com', '4045551078', 'Atlanta', 'USA', 'Wholesale', '2026-10-18', 'Active', 8100),
('Miles', 'Long', 'miles.long@gmail.com', '6025551079', 'Phoenix', 'USA', 'Retail', '2026-10-19', 'Active', 1800),
('Ruby', 'Patterson', 'ruby.patterson@gmail.com', '3035551080', 'Denver', 'USA', 'VIP', '2026-10-20', 'Active', 15000),

('Ezra', 'Hughes', 'ezra.hughes@gmail.com', '2125551081', 'New York', 'USA', 'Retail', '2026-10-21', 'Active', 2100),
('Willow', 'Flores', 'willow.flores@gmail.com', '3125551082', 'Chicago', 'USA', 'Wholesale', '2026-10-22', 'Active', 9000),
('Hudson', 'Washington', 'hudson.washington@gmail.com', '6175551083', 'Boston', 'USA', 'Retail', '2026-10-23', 'Active', 1600),
('Emilia', 'Butler', 'emilia.butler@gmail.com', '2145551084', 'Dallas', 'USA', 'VIP', '2026-10-24', 'Active', 17000),
('Luca', 'Simmons', 'luca.simmons@gmail.com', '7135551085', 'Houston', 'USA', 'Retail', '2026-10-25', 'Active', 1900),
('Ivy', 'Foster', 'ivy.foster@gmail.com', '3055551086', 'Miami', 'USA', 'Wholesale', '2026-10-26', 'Active', 9500),
('Greyson', 'Gonzales', 'greyson.gonzales@gmail.com', '2065551087', 'Seattle', 'USA', 'Retail', '2026-10-27', 'Active', 2200),
('Elena', 'Bryant', 'elena.bryant@gmail.com', '4045551088', 'Atlanta', 'USA', 'VIP', '2026-10-28', 'Active', 15500),
('Theo', 'Alexander', 'theo.alexander@gmail.com', '6025551089', 'Phoenix', 'USA', 'Retail', '2026-10-29', 'Active', 1700),
('Sophie', 'Russell', 'sophie.russell@gmail.com', '3035551090', 'Denver', 'USA', 'Wholesale', '2026-10-30', 'Active', 8800),

('Asher', 'Griffin', 'asher.griffin@gmail.com', '2125551091', 'New York', 'USA', 'Retail', '2026-11-01', 'Active', 1800),
('Mila', 'Diaz', 'mila.diaz@gmail.com', '3125551092', 'Chicago', 'USA', 'VIP', '2026-11-02', 'Active', 16000),
('Leo', 'Hayes', 'leo.hayes2@gmail.com', '6175551093', 'Boston', 'USA', 'Retail', '2026-11-03', 'Active', 2000),
('Freya', 'Myers', 'freya.myers@gmail.com', '2145551094', 'Dallas', 'USA', 'Wholesale', '2026-11-04', 'Active', 10500),
('Finn', 'Ford', 'finn.ford@gmail.com', '7135551095', 'Houston', 'USA', 'Retail', '2026-11-05', 'Active', 1700),
('Isla', 'Hamilton', 'isla.hamilton@gmail.com', '3055551096', 'Miami', 'USA', 'VIP', '2026-11-06', 'Active', 18000),
('Rowan', 'Graham', 'rowan.graham@gmail.com', '2065551097', 'Seattle', 'USA', 'Retail', '2026-11-07', 'Active', 2300),
('Luna', 'Sullivan', 'luna.sullivan@gmail.com', '4045551098', 'Atlanta', 'USA', 'Wholesale', '2026-11-08', 'Active', 8500),
('Elias', 'Wallace', 'elias.wallace@gmail.com', '6025551099', 'Phoenix', 'USA', 'Retail', '2026-11-09', 'Active', 1500),
('Clara', 'Woods', 'clara.woods@gmail.com', '3035551100', 'Denver', 'USA', 'VIP', '2026-11-10', 'Active', 14500);

--SELECT  
--COUNT(*) 
--FROM Employees;

--SELECT  
--COUNT(*) 
--FROM Customers;
