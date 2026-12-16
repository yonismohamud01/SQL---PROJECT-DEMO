
-- ================================================
-- CREATE TABLE Orders
-- ===============================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY,
    CustomerID INT NOT NULL,
    EmployeeID INT,
    OrderDate DATE NOT NULL,
    OrderStatus VARCHAR(30),
    SalesChannel VARCHAR(30),
    ShippingAddress VARCHAR(255),
    Subtotal DECIMAL(12,2) DEFAULT 0,
    DiscountAmount DECIMAL(12,2) DEFAULT 0,
    TaxAmount DECIMAL(12,2) DEFAULT 0,
    TotalAmount DECIMAL(12,2) DEFAULT 0,

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID)
);

-- ================================================
-- CREATE TABLE OrderDetails
-- ===============================================


CREATE TABLE dbo.OrderDetails (
    OrderDetailID INT PRIMARY KEY IDENTITY ,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(12,2) NOT NULL,
    DiscountPercent DECIMAL(5,2) DEFAULT 0,
    LineTotal DECIMAL(12,2),

    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID)
);

-- ================================================
-- CREATE TABLE cities
-- ===============================================


CREATE TABLE Cities
(
    CityID INT IDENTITY PRIMARY KEY,
    CityName VARCHAR(100) NOT NULL,
    StateProvince VARCHAR(100),
    Country VARCHAR(100) NOT NULL,
    Region VARCHAR(100),
    PostalCode VARCHAR(20),
    Population BIGINT,
    CityStatus VARCHAR(30)
);


-- ================================================
-- CREATE TABLE PAYMENTS
-- ================================================

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY IDENTITY,
    OrderID INT NOT NULL,
    PaymentDate DATE,
    PaymentMethod VARCHAR(50),
    PaymentAmount DECIMAL(12,2),
    PaymentStatus VARCHAR(30),
    TransactionReference VARCHAR(100),

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID)
);


-- ==========================================
-- INSERT Orders
-- ==========================================

INSERT INTO dbo.Orders
(
    CustomerID,
    EmployeeID,
    OrderDate,
    OrderStatus,
    SalesChannel,
    ShippingAddress,
    Subtotal,
    DiscountAmount,
    TaxAmount,
    TotalAmount
)
VALUES
(57, 34, '2025-07-17', 'Delivered', 'Online', 'Philadelphia, USA', 1928.26, 213.75, 131.98, 1846.49),
(17, 20, '2025-04-22', 'Cancelled', 'Online', 'Dallas, USA', 776.98, 61.29, 51.50, 767.19),
(39, 4, '2025-03-01', 'Processing', 'In-Store', 'San Diego, USA', 1857.13, 70.16, 156.53, 1943.50),
(48, 1, '2025-10-08', 'Shipped', 'Online', 'Miami, USA', 2271.00, 198.68, 154.78, 2227.10),
(79, 34, '2025-09-26', 'Delivered', 'Online', 'Seattle, USA', 4439.70, 145.31, 367.39, 4661.78),
(1, 37, '2025-08-24', 'Delivered', 'Online', 'Chicago, USA', 983.46, 20.12, 89.51, 1052.85),
(20, 22, '2025-05-25', 'Processing', 'Online', 'New York, USA', 289.58, 27.15, 18.46, 280.89),
(36, 5, '2025-03-31', 'Processing', 'Phone', 'New York, USA', 4104.48, 185.14, 351.29, 4270.63),
(80, 20, '2025-01-28', 'Delivered', 'Online', 'San Francisco, USA', 617.94, 2.36, 37.14, 652.72),
(22, 35, '2025-01-07', 'Delivered', 'In-Store', 'Miami, USA', 2998.20, 334.22, 259.31, 2923.29),
(65, 27, '2025-10-14', 'Returned', 'Online', 'Atlanta, USA', 2129.23, 26.64, 171.50, 2274.09),
(9, 24, '2025-07-22', 'Delivered', 'Online', 'Dallas, USA', 795.78, 5.36, 66.99, 857.41),
(99, 22, '2025-09-10', 'Processing', 'Online', 'San Francisco, USA', 3596.42, 240.94, 238.88, 3594.36),
(7, 35, '2025-11-23', 'Delivered', 'Online', 'San Diego, USA', 3057.38, 365.75, 205.92, 2897.55),
(31, 20, '2025-12-25', 'Delivered', 'In-Store', 'Denver, USA', 828.01, 82.26, 45.96, 791.71),
(65, 28, '2025-04-21', 'Delivered', 'Online', 'Atlanta, USA', 1922.04, 162.60, 140.39, 1899.83),
(24, 15, '2025-07-31', 'Processing', 'Online', 'Boston, USA', 3412.27, 265.69, 300.87, 3447.45),
(16, 19, '2025-12-17', 'Shipped', 'In-Store', 'New York, USA', 864.36, 97.89, 55.34, 821.81),
(64, 9, '2025-07-28', 'Delivered', 'In-Store', 'Denver, USA', 2973.00, 235.28, 194.97, 2932.69),
(68, 10, '2025-09-19', 'Delivered', 'Phone', 'Chicago, USA', 3722.74, 65.31, 251.17, 3908.60),
(74, 8, '2025-09-12', 'Delivered', 'Online', 'Philadelphia, USA', 2945.34, 162.65, 214.91, 2997.60),
(92, 6, '2025-09-03', 'Shipped', 'Online', 'San Francisco, USA', 245.71, 28.85, 13.45, 230.31),
(72, 32, '2025-06-11', 'Shipped', 'In-Store', 'Dallas, USA', 3075.07, 154.50, 281.88, 3202.45),
(34, 14, '2025-03-14', 'Delivered', 'Online', 'Phoenix, USA', 3700.09, 328.84, 215.18, 3586.43),
(82, 29, '2025-06-20', 'Shipped', 'Online', 'New York, USA', 225.82, 8.26, 19.88, 237.44),
(74, 18, '2025-04-14', 'Processing', 'Phone', 'Denver, USA', 693.34, 48.61, 63.13, 707.86),
(5, 33, '2025-10-25', 'Delivered', 'Online', 'Philadelphia, USA', 3193.66, 246.39, 187.79, 3135.06),
(90, 18, '2025-12-26', 'Delivered', 'Online', 'Austin, USA', 2086.57, 105.02, 196.07, 2177.62),
(44, 18, '2025-11-28', 'Delivered', 'In-Store', 'Dallas, USA', 3344.05, 15.25, 235.73, 3564.53),
(65, 29, '2025-10-31', 'Delivered', 'Online', 'Dallas, USA', 3537.79, 91.03, 316.94, 3763.70),
(9, 16, '2025-05-24', 'Delivered', 'In-Store', 'Austin, USA', 1494.03, 56.78, 127.05, 1564.30),
(82, 28, '2025-07-24', 'Delivered', 'In-Store', 'Miami, USA', 3330.53, 383.63, 267.09, 3213.99),
(99, 20, '2025-07-21', 'Delivered', 'In-Store', 'Dallas, USA', 3682.11, 384.23, 215.96, 3513.84),
(41, 16, '2025-12-20', 'Shipped', 'Online', 'Denver, USA', 1376.86, 153.34, 85.50, 1309.02),
(30, 16, '2025-03-15', 'Delivered', 'Online', 'Phoenix, USA', 2054.53, 66.32, 145.20, 2133.41),
(49, 21, '2025-07-27', 'Delivered', 'Online', 'San Diego, USA', 2664.12, 132.96, 228.83, 2759.99),
(69, 16, '2025-10-16', 'Processing', 'Online', 'Atlanta, USA', 539.56, 18.84, 51.59, 572.31),
(47, 22, '2025-01-06', 'Delivered', 'Online', 'Denver, USA', 2780.57, 35.44, 195.25, 2940.38),
(15, 37, '2025-08-27', 'Delivered', 'Online', 'Los Angeles, USA', 3133.37, 224.54, 218.74, 3127.57),
(5, 13, '2025-01-10', 'Delivered', 'Online', 'Philadelphia, USA', 4101.47, 313.60, 350.46, 4138.33),
(41, 27, '2025-01-26', 'Shipped', 'In-Store', 'Los Angeles, USA', 3050.45, 33.61, 281.00, 3297.84),
(65, 7, '2025-03-02', 'Cancelled', 'Phone', 'Boston, USA', 659.87, 72.96, 46.83, 633.74),
(7, 12, '2025-11-28', 'Processing', 'Online', 'Los Angeles, USA', 1730.36, 79.60, 114.55, 1765.31),
(22, 19, '2025-10-08', 'Shipped', 'Online', 'Austin, USA', 1109.79, 6.35, 96.13, 1199.57),
(24, 22, '2025-08-20', 'Delivered', 'Online', 'San Francisco, USA', 2728.38, 310.91, 170.35, 2587.82),
(7, 12, '2025-12-08', 'Delivered', 'Online', 'San Diego, USA', 3938.00, 331.00, 268.49, 3875.49),
(85, 21, '2025-11-12', 'Delivered', 'In-Store', 'Austin, USA', 3043.09, 284.49, 249.07, 3007.67),
(1, 16, '2025-02-19', 'Cancelled', 'In-Store', 'Miami, USA', 3650.71, 247.78, 304.91, 3707.84),
(96, 15, '2025-03-23', 'Delivered', 'In-Store', 'Los Angeles, USA', 141.07, 12.09, 12.61, 141.59),
(58, 35, '2025-06-07', 'Processing', 'Online', 'Phoenix, USA', 3666.83, 10.74, 219.72, 3875.81),
(44, 31, '2025-06-01', 'Returned', 'In-Store', 'Los Angeles, USA', 352.59, 4.21, 26.18, 374.56),
(95, 14, '2025-06-23', 'Delivered', 'Online', 'Austin, USA', 2689.22, 219.48, 191.66, 2661.40),
(8, 31, '2025-05-14', 'Delivered', 'Phone', 'Dallas, USA', 647.75, 10.12, 50.83, 688.46),
(10, 11, '2025-02-28', 'Delivered', 'In-Store', 'Dallas, USA', 1752.64, 54.05, 146.20, 1844.79),
(13, 17, '2025-10-26', 'Delivered', 'Online', 'Chicago, USA', 344.40, 39.89, 27.05, 331.56),
(97, 2, '2025-04-26', 'Delivered', 'Online', 'Boston, USA', 3207.02, 228.19, 209.17, 3188.00),
(21, 13, '2025-05-11', 'Pending', 'Online', 'Dallas, USA', 3958.60, 48.05, 257.45, 4168.00),
(31, 30, '2025-08-17', 'Processing', 'Online', 'Miami, USA', 1407.16, 31.78, 99.48, 1474.86),
(36, 3, '2025-07-05', 'Cancelled', 'Online', 'Phoenix, USA', 2434.05, 10.74, 161.14, 2584.45),
(9, 10, '2025-07-08', 'Processing', 'Online', 'Denver, USA', 363.40, 39.60, 22.00, 345.80),
(47, 5, '2025-11-02', 'Cancelled', 'Phone', 'Dallas, USA', 3868.08, 464.03, 306.41, 3710.46),
(84, 34, '2025-08-13', 'Delivered', 'Online', 'Phoenix, USA', 3616.78, 230.22, 334.88, 3721.44),
(21, 7, '2025-12-15', 'Delivered', 'Online', 'Dallas, USA', 2493.58, 132.93, 154.84, 2515.49),
(73, 23, '2025-12-25', 'Delivered', 'Online', 'Dallas, USA', 3298.04, 155.19, 280.61, 3423.46),
(16, 9, '2025-10-17', 'Processing', 'Online', 'San Diego, USA', 1803.84, 172.39, 160.98, 1792.43),
(96, 19, '2025-09-21', 'Delivered', 'Online', 'Phoenix, USA', 2345.92, 200.60, 192.17, 2337.49),
(70, 23, '2025-12-22', 'Delivered', 'In-Store', 'Seattle, USA', 2535.46, 8.68, 246.00, 2772.78),
(56, 31, '2025-07-23', 'Delivered', 'Online', 'Seattle, USA', 327.39, 8.56, 25.70, 344.53),
(65, 10, '2025-05-23', 'Cancelled', 'In-Store', 'Los Angeles, USA', 1058.17, 65.52, 65.30, 1057.95),
(27, 29, '2025-10-30', 'Processing', 'In-Store', 'Miami, USA', 2263.15, 157.80, 181.09, 2286.44),
(64, 4, '2025-01-06', 'Shipped', 'Online', 'Boston, USA', 2657.69, 147.27, 222.49, 2732.91),
(14, 23, '2025-06-05', 'Cancelled', 'Online', 'Phoenix, USA', 1487.02, 119.73, 88.51, 1455.80),
(22, 30, '2025-12-29', 'Cancelled', 'In-Store', 'Houston, USA', 3561.60, 18.79, 318.44, 3861.25),
(81, 29, '2025-09-11', 'Processing', 'Online', 'Los Angeles, USA', 645.26, 71.56, 35.80, 609.50),
(70, 21, '2025-01-26', 'Delivered', 'In-Store', 'Atlanta, USA', 2224.00, 168.85, 177.53, 2232.68),
(72, 16, '2025-02-28', 'Processing', 'In-Store', 'Boston, USA', 2734.84, 6.32, 231.39, 2959.91),
(82, 31, '2025-02-10', 'Delivered', 'Online', 'Dallas, USA', 857.83, 69.09, 49.23, 837.97),
(78, 16, '2025-06-01', 'Delivered', 'Phone', 'Denver, USA', 3840.18, 412.54, 209.56, 3637.20),
(2, 12, '2025-01-04', 'Cancelled', 'Online', 'Seattle, USA', 4089.62, 331.11, 308.40, 4066.91),
(51, 2, '2025-02-21', 'Delivered', 'In-Store', 'San Francisco, USA', 1498.15, 54.08, 104.29, 1548.36),
(91, 7, '2025-09-24', 'Pending', 'Online', 'Chicago, USA', 349.97, 30.07, 31.89, 351.79),
(50, 29, '2025-08-19', 'Delivered', 'In-Store', 'San Diego, USA', 978.59, 62.44, 72.12, 988.27),
(50, 27, '2025-03-12', 'Delivered', 'Phone', 'Philadelphia, USA', 2729.52, 102.44, 166.07, 2793.15),
(5, 20, '2025-08-07', 'Pending', 'In-Store', 'Chicago, USA', 1342.05, 136.55, 113.09, 1318.59),
(86, 13, '2025-09-25', 'Delivered', 'Online', 'Atlanta, USA', 3727.37, 170.60, 352.28, 3909.05),
(39, 11, '2025-11-04', 'Delivered', 'Online', 'Houston, USA', 2269.66, 26.22, 207.24, 2450.68),
(74, 36, '2025-10-19', 'Delivered', 'Online', 'Philadelphia, USA', 2280.79, 155.77, 179.30, 2304.32),
(74, 30, '2025-04-24', 'Delivered', 'Online', 'Chicago, USA', 1868.07, 50.98, 152.25, 1969.34),
(56, 22, '2025-01-13', 'Shipped', 'Online', 'Denver, USA', 743.81, 57.48, 65.64, 751.97),
(53, 1, '2025-07-12', 'Delivered', 'In-Store', 'Atlanta, USA', 329.68, 21.75, 24.86, 332.79),
(3, 18, '2025-05-17', 'Delivered', 'Online', 'Houston, USA', 508.08, 34.47, 29.62, 503.23),
(4, 18, '2025-09-26', 'Cancelled', 'Online', 'Philadelphia, USA', 3493.19, 26.84, 319.87, 3786.22),
(66, 37, '2025-05-10', 'Delivered', 'Online', 'Philadelphia, USA', 281.13, 22.40, 23.46, 282.19),
(59, 28, '2025-02-27', 'Cancelled', 'Online', 'Boston, USA', 1734.21, 111.81, 117.71, 1740.11),
(76, 26, '2025-04-19', 'Delivered', 'Online', 'Los Angeles, USA', 1217.81, 63.92, 103.54, 1257.43),
(17, 31, '2025-11-12', 'Shipped', 'Online', 'Dallas, USA', 2439.77, 108.32, 154.44, 2485.89),
(55, 24, '2025-04-23', 'Delivered', 'Online', 'Phoenix, USA', 1110.82, 82.93, 84.23, 1112.12),
(47, 22, '2025-11-26', 'Shipped', 'Online', 'Miami, USA', 3658.93, 30.75, 247.55, 3875.73),
(26, 5, '2025-10-10', 'Delivered', 'Online', 'Seattle, USA', 1686.66, 5.79, 156.90, 1837.77),
(29, 29, '2025-12-27', 'Delivered', 'Online', 'Philadelphia, USA', 1151.18, 70.28, 104.41, 1185.31),
(23, 29, '2025-03-21', 'Shipped', 'In-Store', 'New York, USA', 296.05, 32.45, 19.44, 283.04),
(46, 17, '2025-04-13', 'Delivered', 'In-Store', 'Miami, USA', 3288.21, 244.12, 272.67, 3316.76),
(44, 11, '2025-10-06', 'Pending', 'In-Store', 'Los Angeles, USA', 1528.12, 11.17, 130.85, 1647.80),
(10, 22, '2025-07-12', 'Cancelled', 'Phone', 'New York, USA', 1883.99, 69.41, 130.98, 1945.56),
(25, 33, '2025-10-15', 'Shipped', 'Phone', 'Los Angeles, USA', 1009.02, 69.38, 77.20, 1016.84),
(64, 16, '2025-11-06', 'Delivered', 'Online', 'Atlanta, USA', 1442.50, 104.41, 103.68, 1441.77),
(17, 17, '2025-05-03', 'Pending', 'Phone', 'San Diego, USA', 2601.69, 153.00, 216.06, 2664.75),
(9, 36, '2025-05-16', 'Processing', 'Online', 'Denver, USA', 136.74, 8.79, 11.90, 139.85),
(19, 1, '2025-03-27', 'Delivered', 'Online', 'Houston, USA', 1036.24, 119.48, 78.54, 995.30),
(62, 19, '2025-09-21', 'Delivered', 'In-Store', 'Austin, USA', 4411.98, 470.95, 248.10, 4189.13),
(9, 6, '2025-09-24', 'Delivered', 'Online', 'Chicago, USA', 3305.96, 133.20, 285.23, 3457.99),
(15, 14, '2025-09-24', 'Processing', 'Online', 'Los Angeles, USA', 2168.40, 164.29, 138.16, 2142.27),
(8, 23, '2025-02-25', 'Pending', 'Online', 'Houston, USA', 2334.39, 206.06, 131.02, 2259.35),
(54, 14, '2025-08-09', 'Cancelled', 'In-Store', 'Austin, USA', 2329.05, 204.92, 193.73, 2317.86),
(56, 15, '2025-04-26', 'Shipped', 'Online', 'San Diego, USA', 3358.62, 402.87, 283.61, 3239.36),
(83, 24, '2025-08-18', 'Delivered', 'Online', 'Seattle, USA', 1089.74, 115.54, 87.34, 1061.54),
(16, 14, '2025-08-05', 'Delivered', 'Online', 'Chicago, USA', 2330.52, 123.02, 144.14, 2351.64),
(93, 26, '2025-06-04', 'Delivered', 'In-Store', 'Denver, USA', 1864.95, 101.41, 151.18, 1914.72),
(86, 27, '2025-10-02', 'Processing', 'Online', 'Atlanta, USA', 1318.48, 124.22, 115.59, 1309.85),
(73, 32, '2025-07-07', 'Processing', 'In-Store', 'Houston, USA', 1580.09, 96.51, 91.29, 1574.87),
(7, 11, '2025-09-24', 'Shipped', 'Online', 'Boston, USA', 1838.71, 54.59, 119.07, 1903.19),
(23, 20, '2025-08-27', 'Shipped', 'In-Store', 'Los Angeles, USA', 2543.05, 139.48, 158.02, 2561.59),
(85, 14, '2025-06-13', 'Pending', 'Online', 'San Diego, USA', 1562.87, 157.18, 94.03, 1499.72),
(27, 24, '2025-06-12', 'Delivered', 'Phone', 'San Diego, USA', 2546.45, 300.02, 220.58, 2467.01),
(4, 36, '2025-11-23', 'Delivered', 'Phone', 'Los Angeles, USA', 95.50, 0.87, 8.98, 103.61),
(42, 5, '2025-05-21', 'Pending', 'Online', 'New York, USA', 3796.38, 14.52, 355.97, 4137.83),
(54, 31, '2025-09-30', 'Returned', 'In-Store', 'Houston, USA', 330.06, 38.91, 18.49, 309.64),
(98, 1, '2025-04-06', 'Delivered', 'Online', 'Phoenix, USA', 376.17, 5.86, 35.74, 406.05),
(98, 3, '2025-08-13', 'Delivered', 'Online', 'Phoenix, USA', 2909.60, 161.65, 201.93, 2949.88),
(2, 30, '2025-08-29', 'Delivered', 'Phone', 'Phoenix, USA', 3239.69, 11.77, 276.62, 3504.54),
(15, 32, '2025-04-06', 'Cancelled', 'Online', 'Seattle, USA', 2318.48, 40.75, 153.08, 2430.81),
(49, 21, '2025-02-01', 'Shipped', 'Online', 'Los Angeles, USA', 3257.96, 95.21, 243.62, 3406.37),
(45, 7, '2025-03-06', 'Delivered', 'Online', 'San Francisco, USA', 1905.61, 102.16, 115.95, 1919.40),
(90, 10, '2025-11-01', 'Delivered', 'Online', 'San Francisco, USA', 2154.75, 48.20, 180.60, 2287.15),
(59, 23, '2025-06-02', 'Delivered', 'In-Store', 'Boston, USA', 3785.74, 441.69, 224.00, 3568.05),
(94, 21, '2025-03-26', 'Pending', 'Online', 'Philadelphia, USA', 3124.64, 150.90, 256.80, 3230.54),
(10, 35, '2025-08-05', 'Cancelled', 'In-Store', 'Phoenix, USA', 3538.80, 113.16, 258.36, 3684.00),
(39, 4, '2025-09-28', 'Delivered', 'In-Store', 'Phoenix, USA', 2776.30, 80.59, 212.72, 2908.43),
(48, 37, '2025-05-16', 'Shipped', 'Phone', 'Phoenix, USA', 3939.64, 245.38, 280.49, 3974.75),
(58, 7, '2025-04-29', 'Processing', 'Online', 'New York, USA', 2875.88, 330.66, 159.46, 2704.68),
(26, 32, '2025-02-20', 'Delivered', 'In-Store', 'Seattle, USA', 266.07, 17.40, 21.43, 270.10),
(53, 7, '2025-05-10', 'Delivered', 'Phone', 'Los Angeles, USA', 257.79, 29.93, 20.52, 248.38),
(14, 26, '2025-01-12', 'Returned', 'Phone', 'Miami, USA', 2648.20, 248.90, 189.29, 2588.59),
(33, 2, '2025-10-30', 'Delivered', 'In-Store', 'Chicago, USA', 3158.72, 51.40, 238.37, 3345.69),
(74, 18, '2025-12-05', 'Delivered', 'Online', 'Houston, USA', 2853.39, 217.77, 190.60, 2826.22),
(19, 33, '2025-10-01', 'Delivered', 'Online', 'Dallas, USA', 1591.00, 125.91, 99.79, 1564.88),
(100, 21, '2025-02-07', 'Delivered', 'Online', 'Los Angeles, USA', 2269.21, 191.04, 168.40, 2246.57),
(61, 24, '2025-10-10', 'Delivered', 'In-Store', 'Dallas, USA', 912.89, 99.11, 54.53, 868.31),
(55, 4, '2025-02-22', 'Cancelled', 'Phone', 'Atlanta, USA', 2283.78, 230.63, 169.37, 2222.52),
(17, 7, '2025-09-15', 'Shipped', 'Online', 'Los Angeles, USA', 1593.98, 88.37, 129.20, 1634.81),
(100, 5, '2025-02-07', 'Delivered', 'In-Store', 'Miami, USA', 2008.10, 32.02, 178.84, 2154.92),
(55, 3, '2025-09-04', 'Processing', 'Online', 'Houston, USA', 2479.58, 197.80, 206.47, 2488.25),
(18, 9, '2025-06-13', 'Delivered', 'Phone', 'San Diego, USA', 1571.65, 151.40, 118.08, 1538.33),
(28, 12, '2025-02-14', 'Delivered', 'Online', 'San Diego, USA', 2633.78, 124.42, 240.44, 2749.80),
(9, 7, '2025-03-16', 'Shipped', 'In-Store', 'San Francisco, USA', 1825.84, 135.30, 133.51, 1824.05),
(6, 5, '2025-05-13', 'Delivered', 'Online', 'Houston, USA', 1094.49, 126.49, 78.73, 1046.73),
(74, 27, '2025-10-30', 'Delivered', 'Online', 'Philadelphia, USA', 1098.82, 67.32, 78.01, 1109.51),
(38, 16, '2025-05-17', 'Delivered', 'Phone', 'Philadelphia, USA', 3710.85, 80.53, 282.20, 3912.52),
(90, 19, '2025-09-18', 'Returned', 'In-Store', 'San Diego, USA', 961.61, 37.74, 83.35, 1007.22),
(41, 5, '2025-03-02', 'Delivered', 'Online', 'Atlanta, USA', 3315.88, 91.71, 315.09, 3539.26),
(28, 31, '2025-01-21', 'Delivered', 'Online', 'New York, USA', 2639.84, 117.29, 234.94, 2757.49),
(41, 16, '2025-07-28', 'Shipped', 'Phone', 'San Francisco, USA', 4239.40, 334.83, 371.72, 4276.29),
(42, 27, '2025-03-26', 'Delivered', 'In-Store', 'Miami, USA', 2931.61, 249.66, 261.77, 2943.72),
(79, 29, '2025-12-19', 'Processing', 'Online', 'Denver, USA', 171.01, 18.15, 12.59, 165.45),
(40, 23, '2025-09-04', 'Processing', 'In-Store', 'Los Angeles, USA', 3268.29, 236.37, 216.70, 3248.62),
(52, 5, '2025-09-24', 'Shipped', 'In-Store', 'Phoenix, USA', 2869.68, 296.77, 208.55, 2781.46),
(79, 29, '2025-04-23', 'Shipped', 'Online', 'Austin, USA', 192.03, 18.59, 16.57, 190.01),
(84, 25, '2025-08-04', 'Shipped', 'In-Store', 'Philadelphia, USA', 762.97, 12.32, 72.33, 822.98),
(100, 8, '2025-02-18', 'Pending', 'In-Store', 'Chicago, USA', 3178.00, 45.66, 266.73, 3399.07),
(53, 23, '2025-09-24', 'Delivered', 'Online', 'Philadelphia, USA', 3446.51, 28.15, 323.67, 3742.03),
(33, 35, '2025-08-04', 'Delivered', 'In-Store', 'Austin, USA', 400.01, 36.62, 33.98, 397.37),
(91, 35, '2025-04-26', 'Delivered', 'Online', 'San Diego, USA', 1159.55, 136.28, 69.03, 1092.30),
(45, 3, '2025-04-16', 'Delivered', 'Phone', 'Philadelphia, USA', 602.94, 51.81, 42.81, 593.94),
(28, 16, '2025-03-16', 'Shipped', 'In-Store', 'New York, USA', 656.98, 74.96, 40.90, 622.92),
(48, 6, '2025-01-27', 'Processing', 'In-Store', 'San Diego, USA', 3636.65, 389.81, 230.87, 3477.71),
(89, 21, '2025-01-02', 'Delivered', 'Phone', 'Philadelphia, USA', 2178.90, 64.60, 147.43, 2261.73),
(32, 12, '2025-12-09', 'Pending', 'Online', 'Denver, USA', 1131.19, 92.75, 99.13, 1137.57),
(81, 36, '2025-11-07', 'Processing', 'Online', 'Seattle, USA', 1910.34, 221.36, 101.50, 1790.48),
(80, 3, '2025-10-24', 'Cancelled', 'In-Store', 'New York, USA', 2132.79, 182.69, 189.38, 2139.48),
(70, 19, '2025-09-21', 'Pending', 'In-Store', 'Seattle, USA', 4274.74, 24.89, 388.10, 4637.95),
(37, 4, '2025-02-09', 'Delivered', 'Online', 'Denver, USA', 3344.76, 220.26, 262.47, 3386.97),
(80, 7, '2025-09-22', 'Delivered', 'In-Store', 'Miami, USA', 3308.21, 20.85, 306.51, 3593.87),
(59, 26, '2025-01-01', 'Shipped', 'Phone', 'Dallas, USA', 3729.62, 44.81, 310.66, 3995.47),
(73, 30, '2025-10-12', 'Returned', 'In-Store', 'Phoenix, USA', 4381.00, 132.26, 269.75, 4518.49),
(99, 22, '2025-01-15', 'Pending', 'In-Store', 'San Francisco, USA', 688.46, 50.29, 49.08, 687.25),
(45, 8, '2025-04-11', 'Delivered', 'Online', 'San Francisco, USA', 2015.94, 19.83, 147.67, 2143.78),
(89, 17, '2025-05-14', 'Processing', 'In-Store', 'Boston, USA', 970.90, 102.53, 64.30, 932.67),
(12, 24, '2025-03-16', 'Processing', 'Online', 'Denver, USA', 1845.71, 219.89, 113.57, 1739.39),
(78, 37, '2025-03-06', 'Delivered', 'Online', 'Houston, USA', 3662.50, 193.87, 215.49, 3684.12),
(58, 19, '2025-01-12', 'Returned', 'Online', 'Seattle, USA', 1842.05, 54.73, 170.40, 1957.72),
(82, 7, '2025-06-06', 'Shipped', 'In-Store', 'Seattle, USA', 1637.32, 86.46, 119.90, 1670.76),
(78, 34, '2025-08-16', 'Cancelled', 'Online', 'Phoenix, USA', 1148.94, 24.90, 100.67, 1224.71),
(64, 16, '2025-02-24', 'Delivered', 'Online', 'New York, USA', 3013.92, 315.76, 225.77, 2923.93),
(41, 35, '2025-01-15', 'Delivered', 'Online', 'Austin, USA', 3325.04, 33.26, 201.91, 3493.69),
(92, 7, '2025-12-13', 'Shipped', 'Online', 'Miami, USA', 4347.10, 431.53, 365.73, 4281.30),
(99, 3, '2025-06-20', 'Delivered', 'Online', 'Atlanta, USA', 469.04, 11.07, 44.76, 502.73),
(100, 18, '2025-06-08', 'Delivered', 'In-Store', 'Seattle, USA', 1474.15, 77.52, 136.38, 1533.01),
(98, 10, '2025-11-06', 'Shipped', 'Phone', 'Seattle, USA', 2886.76, 68.04, 189.33, 3008.05),
(10, 37, '2025-06-02', 'Processing', 'In-Store', 'New York, USA', 1824.77, 122.99, 154.07, 1855.85),
(56, 30, '2025-02-03', 'Delivered', 'Online', 'Atlanta, USA', 886.16, 25.71, 75.71, 936.16);


--=================================================
-- insert orderdetails
-- =================================================

INSERT INTO dbo.OrderDetails
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    DiscountPercent,
    LineTotal
)
SELECT
    O.OrderID,
    ((ROW_NUMBER() OVER (ORDER BY O.OrderID) - 1) % 30) + 1,
    ((ROW_NUMBER() OVER (ORDER BY O.OrderID) - 1) % 5) + 1,
    P.UnitPrice,
    CASE
        WHEN ROW_NUMBER() OVER (ORDER BY O.OrderID) % 3 = 0
            THEN 10
        WHEN ROW_NUMBER() OVER (ORDER BY O.OrderID) % 3 = 1
            THEN 5
        ELSE 0
    END,
    CAST(
        (
            ((ROW_NUMBER() OVER (ORDER BY O.OrderID) - 1) % 5) + 1
        ) * P.UnitPrice *
        (
            1.0 -
            CASE
                WHEN ROW_NUMBER() OVER (ORDER BY O.OrderID) % 3 = 0
                    THEN 0.10
                WHEN ROW_NUMBER() OVER (ORDER BY O.OrderID) % 3 = 1
                    THEN 0.05
                ELSE 0
            END
        )
        AS DECIMAL(12,2)
    )
FROM dbo.Orders O
CROSS APPLY
(
    SELECT CAST(
        CASE ((ROW_NUMBER() OVER (ORDER BY O.OrderID) - 1) % 10)
            WHEN 0 THEN 25.00
            WHEN 1 THEN 45.00
            WHEN 2 THEN 60.00
            WHEN 3 THEN 80.00
            WHEN 4 THEN 100.00
            WHEN 5 THEN 125.00
            WHEN 6 THEN 150.00
            WHEN 7 THEN 175.00
            WHEN 8 THEN 200.00
            ELSE 250.00
        END AS DECIMAL(10,2)
    ) AS UnitPrice
) P;



-- ====================================================
-- insert in payment
--= ===================================================

;WITH OrderRows AS
(
    SELECT
        OrderID,
        ROW_NUMBER() OVER (ORDER BY OrderID) AS RN
    FROM dbo.Orders
)
INSERT INTO dbo.Payments
(
    OrderID,
    PaymentDate,
    PaymentMethod,
    PaymentAmount,
    PaymentStatus,
    TransactionReference
)
SELECT
    O.OrderID,

    CASE
        WHEN O.RN % 10 = 0 THEN NULL
        ELSE '2026-11-20'
    END,

    CASE (O.RN - 1) % 5
        WHEN 0 THEN 'Credit Card'
        WHEN 1 THEN 'Debit Card'
        WHEN 2 THEN 'PayPal'
        WHEN 3 THEN 'Bank Transfer'
        ELSE 'Digital Wallet'
    END,

    CASE
        WHEN O.RN % 10 = 0 THEN 0.00
        WHEN O.RN % 5 = 1 THEN 27.00
        WHEN O.RN % 5 = 2 THEN 138.51
        WHEN O.RN % 5 = 3 THEN 233.28
        WHEN O.RN % 5 = 4 THEN 432.00
        ELSE 102.60
    END,

    CASE
        WHEN O.RN % 10 = 0 THEN 'Pending'
        WHEN O.RN % 5 = 1 THEN 'Partial'
        WHEN O.RN % 5 = 2 THEN 'Refunded'
        ELSE 'Paid'
    END,

    CONCAT(
        'TXN-2026-',
        RIGHT('00000' + CAST(O.RN AS VARCHAR(5)), 5)
    )

FROM OrderRows O;



INSERT INTO Cities
(
    CityName,
    StateProvince,
    Country,
    Region,
    PostalCode,
    Population,
    CityStatus
)
VALUES
('New York','New York','USA','North America','10001',8804190,'Active'),
('Los Angeles','California','USA','North America','90001',3898747,'Active'),
('Chicago','Illinois','USA','North America','60601',2746388,'Active'),
('Houston','Texas','USA','North America','77001',2304580,'Active'),
('Phoenix','Arizona','USA','North America','85001',1608139,'Active'),
('Dallas','Texas','USA','North America','75201',1304379,'Active'),
('Miami','Florida','USA','North America','33101',442241,'Active'),
('Boston','Massachusetts','USA','North America','02101',675647,'Active'),
('Seattle','Washington','USA','North America','98101',737015,'Active'),
('Denver','Colorado','USA','North America','80201',715522,'Active'),
('Toronto','Ontario','Canada','North America','M5H',2794356,'Active'),
('Vancouver','British Columbia','Canada','North America','V5K',662248,'Active'),
('London','England','UK','Europe','SW1A',8982000,'Active'),
('Manchester','England','UK','Europe','M1',568996,'Active'),
('Paris','Ile-de-France','France','Europe','75001',2102650,'Active'),
('Berlin','Berlin','Germany','Europe','10115',3677472,'Active'),
('Dubai','Dubai','UAE','Middle East','00000',3600000,'Active'),
('Riyadh','Riyadh','Saudi Arabia','Middle East','11564',7676654,'Active'),
('Mogadishu','Banaadir','Somalia','Africa','00000',2500000,'Active'),
('Nairobi','Nairobi County','Kenya','Africa','00100',4397073,'Active');

