CREATE DATABASE InventoryAnalytics;
GO

USE InventoryAnalytics;
GO

-- 1. Product Table
CREATE TABLE DimProduct (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitCost DECIMAL(10,2),
    SellingPrice DECIMAL(10,2)
);

-- 2. Supplier Table
CREATE TABLE DimSupplier (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    Region VARCHAR(50),
    LeadTimeDays INT
);

-- 3. Date Table
CREATE TABLE DimDate (
    DateID INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Month INT,
    Quarter INT
);

-- 4. Sales/Fact Table
CREATE TABLE FactInventory (
    TransactionID INT PRIMARY KEY,
    ProductID INT,
    SupplierID INT,
    DateID INT,
    StockOnHand INT,
    OrderedQty INT,
    DeliveredQty INT,
    DaysToDeliver INT
);

-- Insert Products
INSERT INTO DimProduct VALUES 
(1,'Wireless Mouse','Electronics',12.50,25.00),
(2,'Mechanical Keyboard','Electronics',45.00,89.00),
(3,'Coffee Mug','Kitchen',3.20,8.50),
(4,'Notebook','Stationery',1.10,3.99),
(5,'USB-C Cable','Electronics',4.50,12.99),
(6,'Desk Lamp','Home',18.00,39.99),
(7,'Chair Mat','Office',25.00,55.00),
(8,'Water Bottle','Sports',5.50,14.99);

-- Insert Suppliers
INSERT INTO DimSupplier VALUES 
(1,'TechImport Inc','Asia',14),
(2,'LocalGoods','North America',5),
(3,'GlobalTraders','Europe',10),
(4,'QuickShip','North America',3);

-- Insert Dates
INSERT INTO DimDate VALUES 
(20240101,'2024-01-01',2024,1,1),
(20240201,'2024-02-01',2024,2,1),
(20240301,'2024-03-01',2024,3,1),
(20240401,'2024-04-01',2024,4,2),
(20240501,'2024-05-01',2024,5,2),
(20240601,'2024-06-01',2024,6,2);

-- Insert Inventory Transactions
INSERT INTO FactInventory VALUES 
(101,1,1,20240101,45,100,95,16),
(102,2,2,20240101,12,50,50,4),
(103,3,3,20240101,0,200,180,12),
(104,1,1,20240201,40,100,100,14),
(105,4,4,20240201,120,60,60,3),
(106,2,2,20240201,8,75,70,7),
(107,5,1,20240301,25,150,130,18),
(108,3,3,20240301,0,250,240,11),
(109,6,4,20240301,60,40,40,3),
(110,7,2,20240401,10,30,28,6),
(111,8,3,20240401,90,100,95,12),
(112,1,1,20240401,35,120,118,15),
(113,5,1,20240501,5,200,190,17),
(114,2,2,20240501,3,100,95,6),
(115,3,3,20240501,0,300,280,13),
(116,6,4,20240601,45,50,50,2),
(117,7,2,20240601,2,40,38,5),
(118,8,3,20240601,70,80,75,11),
(119,4,4,20240601,95,30,30,3),
(120,1,1,20240601,25,150,145,16);

SELECT COUNT(*) as TotalRows FROM FactInventory;


SELECT * FROM DimProduct;
SELECT * FROM DimSupplier;
SELECT * FROM DimDate;
SELECT * FROM FactInventory;