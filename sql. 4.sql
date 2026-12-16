-- ================================================
-- CREATE TABLE ProductCategories
-- ===============================================

CREATE TABLE ProductCategories (
    CategoryID INT PRIMARY KEY IDENTITY,
    CategoryName VARCHAR(100) NOT NULL,
    CategoryDescription VARCHAR(255),
    Status VARCHAR(30)
);

-- ================================================
-- CREATE TABLE Suppliers
-- ===============================================

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY IDENTITY,
    SupplierName VARCHAR(150) NOT NULL,
    ContactPerson VARCHAR(100),
    Email VARCHAR(150),
    Phone VARCHAR(30),
    City VARCHAR(100),
    Country VARCHAR(100),
    PaymentTerms VARCHAR(50),
    SupplierStatus VARCHAR(30)
);

-- ================================================
-- CREATE TABLE Products
-- ===============================================

CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY,
    ProductName VARCHAR(150) NOT NULL,
    SKU VARCHAR(50) UNIQUE,
    CategoryID INT,
    SupplierID INT,
    CostPrice DECIMAL(12,2),
    SellingPrice DECIMAL(12,2),
    ReorderLevel INT,
    ProductStatus VARCHAR(30),
    CreatedAt DATE,

    FOREIGN KEY (CategoryID)
        REFERENCES ProductCategories(CategoryID),

    FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
);


-- ==========================================
-- INSERT ProductCategories
-- ==========================================


INSERT INTO ProductCategories
(CategoryName, CategoryDescription, Status)
VALUES
('Electronics', 'Electronic devices and accessories', 'Active'),
('Computers', 'Laptops, desktops and computer accessories', 'Active'),
('Mobile Phones', 'Smartphones and mobile accessories', 'Active'),
('Furniture', 'Office and home furniture', 'Active'),
('Clothing', 'Men and women apparel', 'Active'),
('Home Appliances', 'Household electrical appliances', 'Active'),
('Sports', 'Sports and fitness equipment', 'Active'),
('Beauty', 'Beauty and personal care products', 'Active'),
('Office Supplies', 'Stationery and office materials', 'Active'),
('Accessories', 'General consumer accessories', 'Active');


-- ==========================================
-- INSERT Suppliers
-- ==========================================

INSERT INTO Suppliers
(SupplierName, ContactPerson, Email, Phone, City, Country, PaymentTerms, SupplierStatus)
VALUES
('TechSource Global', 'Robert Wilson', 'robert@techsource.com', '2125552001', 'New York', 'USA', 'Net 30', 'Active'),
('Digital World Ltd', 'Ahmed Hassan', 'ahmed@digitalworld.com', '447700200002', 'London', 'UK', 'Net 45', 'Active'),
('Prime Electronics', 'David Chen', 'david@primeelectronics.com', '8525552003', 'Hong Kong', 'China', 'Net 30', 'Active'),
('Global Computer Supply', 'James Carter', 'james@globalcomputer.com', '14165552004', 'Toronto', 'Canada', 'Net 60', 'Active'),
('Modern Furniture Co', 'Michael Adams', 'michael@modernfurniture.com', '12125552005', 'New York', 'USA', 'Net 30', 'Active'),
('Fashion Wholesale Group', 'Emma Brown', 'emma@fashionwholesale.com', '44205552006', 'Manchester', 'UK', 'Net 45', 'Active'),
('Smart Mobile Distributors', 'Daniel Lee', 'daniel@smartmobile.com', '8525552007', 'Shenzhen', 'China', 'Net 30', 'Active'),
('HomeTech Suppliers', 'Sarah Miller', 'sarah@hometech.com', '49305552008', 'Berlin', 'Germany', 'Net 30', 'Active'),
('Sports Equipment Direct', 'John Davis', 'john@sportsdirect.com', '12125552009', 'Chicago', 'USA', 'Net 15', 'Active'),
('Beauty Essentials Ltd', 'Sophia Taylor', 'sophia@beautyessentials.com', '44205552010', 'London', 'UK', 'Net 30', 'Active'),
('OfficePro Supplies', 'William Thomas', 'william@officepro.com', '14165552011', 'Toronto', 'Canada', 'Net 30', 'Active'),
('Accessory World', 'Olivia Martin', 'olivia@accessoryworld.com', '3365552012', 'Paris', 'France', 'Net 45', 'Active'),
('Elite Electronics', 'Noah Garcia', 'noah@eliteelectronics.com', '12125552013', 'Los Angeles', 'USA', 'Net 60', 'Active'),
('Computer Solutions Inc', 'Mia Robinson', 'mia@computersolutions.com', '14165552014', 'Vancouver', 'Canada', 'Net 30', 'Active'),
('Urban Fashion Supply', 'Lucas White', 'lucas@urbanfashion.com', '49305552015', 'Munich', 'Germany', 'Net 45', 'Active'),
('Appliance Distribution Co', 'Isabella Clark', 'isabella@appliancedistribution.com', '44205552016', 'Birmingham', 'UK', 'Net 30', 'Active'),
('Fitness First Wholesale', 'Ethan Lewis', 'ethan@fitnessfirst.com', '12125552017', 'Boston', 'USA', 'Net 15', 'Active'),
('Personal Care Products Ltd', 'Ava Walker', 'ava@personalcare.com', '3365552018', 'Lyon', 'France', 'Net 30', 'Active'),
('Stationery Business Group', 'Benjamin Hall', 'benjamin@stationerygroup.com', '49305552019', 'Hamburg', 'Germany', 'Net 60', 'Active'),
('Global Trading Partners', 'Charlotte Young', 'charlotte@globaltrading.com', '8525552020', 'Hong Kong', 'China', 'Net 45', 'Active');

-- ==========================================
-- INSERT Products
-- ==========================================

INSERT INTO Products
(ProductName, SKU, CategoryID, SupplierID, CostPrice, SellingPrice, ReorderLevel, ProductStatus, CreatedAt)
VALUES
('Samsung 55-inch Smart TV', 'ELEC-001', 1, 1, 350, 499, 10, 'Active', '2024-01-10'),
('Sony Wireless Headphones', 'ELEC-002', 1, 3, 65, 119, 20, 'Active', '2024-02-15'),
('JBL Bluetooth Speaker', 'ELEC-003', 1, 13, 35, 69, 25, 'Active', '2024-03-20'),
('Apple MacBook Air M3', 'COMP-001', 2, 4, 850, 1099, 8, 'Active', '2024-01-15'),
('Dell Latitude Laptop', 'COMP-002', 2, 14, 620, 849, 12, 'Active', '2024-02-20'),
('HP Desktop Computer', 'COMP-003', 2, 4, 500, 699, 10, 'Active', '2024-03-25'),
('Logitech Wireless Mouse', 'COMP-004', 2, 1, 12, 25, 50, 'Active', '2024-04-10'),
('Apple iPhone 15', 'MOB-001', 3, 7, 650, 799, 15, 'Active', '2024-01-20'),
('Samsung Galaxy S24', 'MOB-002', 3, 7, 600, 799, 15, 'Active', '2024-02-25'),
('Google Pixel 9', 'MOB-003', 3, 13, 550, 699, 12, 'Active', '2024-03-30'),
('Office Executive Desk', 'FURN-001', 4, 5, 180, 299, 5, 'Active', '2024-01-12'),
('Ergonomic Office Chair', 'FURN-002', 4, 5, 95, 179, 10, 'Active', '2024-02-17'),
('Wooden Bookshelf', 'FURN-003', 4, 5, 70, 129, 8, 'Active', '2024-03-22'),
('Men Formal Shirt', 'CLTH-001', 5, 6, 15, 35, 40, 'Active', '2024-01-14'),
('Women Casual Dress', 'CLTH-002', 5, 15, 22, 49, 30, 'Active', '2024-02-19'),
('Men Running Shoes', 'CLTH-003', 5, 6, 35, 79, 25, 'Active', '2024-03-24'),
('LG Washing Machine', 'HOME-001', 6, 8, 320, 449, 6, 'Active', '2024-01-16'),
('Samsung Microwave Oven', 'HOME-002', 6, 16, 85, 139, 10, 'Active', '2024-02-21'),
('Philips Air Fryer', 'HOME-003', 6, 8, 55, 99, 15, 'Active', '2024-03-26'),
('Adjustable Dumbbells', 'SPORT-001', 7, 9, 40, 79, 20, 'Active', '2024-01-18'),
('Yoga Mat Premium', 'SPORT-002', 7, 17, 12, 29, 30, 'Active', '2024-02-23'),
('Treadmill Pro', 'SPORT-003', 7, 9, 350, 599, 5, 'Active', '2024-03-28'),
('Vitamin C Face Serum', 'BEAUTY-001', 8, 10, 8, 19, 40, 'Active', '2024-01-20'),
('Electric Hair Dryer', 'BEAUTY-002', 8, 18, 25, 49, 20, 'Active', '2024-02-25'),
('Skin Care Gift Set', 'BEAUTY-003', 8, 18, 30, 65, 15, 'Active', '2024-03-30'),
('A4 Printing Paper Box', 'OFF-001', 9, 11, 18, 29, 50, 'Active', '2024-01-22'),
('Wireless Keyboard', 'OFF-002', 9, 1, 20, 39, 30, 'Active', '2024-02-27'),
('Office Notebook Pack', 'OFF-003', 9, 19, 5, 12, 100, 'Active', '2024-04-01'),
('Leather Business Bag', 'ACC-001', 10, 12, 35, 79, 15, 'Active', '2024-01-25'),
('Premium Wrist Watch', 'ACC-002', 10, 20, 75, 149, 10, 'Active', '2024-03-05');

--SELECT COUNT(*) AS TotalCategories FROM ProductCategories;

--SELECT COUNT(*) AS TotalSuppliers FROM Suppliers;

--SELECT COUNT(*) AS TotalProducts FROM Products;

