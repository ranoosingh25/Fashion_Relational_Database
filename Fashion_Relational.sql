/* CREATING DATABASE */

create database Fashion_Relational_Database;

/*CREATING TABLE PRODUCTS */

create table Products
( 
ProductID INT IDENTITY(1,1) PRIMARY KEY,
SKU VARCHAR(30) NOT NULL,
ProductName VARCHAR(100) NOT NULL,
Category VARCHAR(50) NOT NULL,
Brand VARCHAR(100),
Price DECIMAL(10,2) NOT NULL,
CreatedAt DATETIME2 DEFAULT SYSDATETIME(),

CONSTRAINT UQ_Products_SKU UNIQUE(SKU),
CONSTRAINT CHK_Products_Price CHECK (Price > 0)
)

SELECT * FROM Products;

/* CREATING TABLE STORES */

CREATE TABLE Stores
(
StoreID INT IDENTITY(1,1) PRIMARY KEY,
StoreName VARCHAR(100) NOT NULL,
City VARCHAR(50) NOT NULL,
State VARCHAR(50) DEFAULT 'Maharashtra',
Channel VARCHAR(20) NOT NULL,

CONSTRAINT CHK_Stores_Channel
CHECK (Channel IN ('Offline', 'Online'))
)

SELECT * FROM Stores;

/* CREATING TABLE SEASONS */

CREATE TABLE Seasons
(
SeasonID INT IDENTITY(1,1) PRIMARY KEY,
SeasonName VARCHAR(50) NOT NULL,
SeasonYear INT NOT NULL,
StartDate DATE NOT NULL,
EndDate DATE NOT NULL,

CONSTRAINT CHK_Seasons_Year
CHECK (SeasonYear >= 2020),

CONSTRAINT CHK_Seasons_Dates
CHECK (EndDate >= StartDate),

CONSTRAINT UQ_Seasons_Name_Year
UNIQUE (SeasonName, SeasonYear)
);

SELECT * FROM Seasons;

/* CREATING TABLE PRODUCTSEASONS */

CREATE TABLE ProductSeasons
(
ProductSeasonID INT IDENTITY(1,1) PRIMARY KEY,
ProductID INT NOT NULL,
SeasonID INT NOT NULL,

CONSTRAINT FK_ProductSeasons_Products
FOREIGN KEY (ProductID)
REFERENCES Products(ProductID),

CONSTRAINT FK_ProductSeasons_Seasons
FOREIGN KEY (SeasonID)
REFERENCES Seasons(SeasonID),

CONSTRAINT UQ_ProductSeasons
UNIQUE (ProductID, SeasonID)
);

SELECT * FROM ProductSeasons;

/* CREATING TABLE SALES */

CREATE TABLE Sales
(
    SaleID BIGINT IDENTITY(1,1) PRIMARY KEY,
    InvoiceNumber VARCHAR(50) NOT NULL,
    ProductID INT NOT NULL,
    StoreID INT NOT NULL,
    SeasonID INT NOT NULL,
    SaleDate DATE NOT NULL,
    Quantity INT NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID),

    FOREIGN KEY (StoreID)
        REFERENCES Stores(StoreID),

    FOREIGN KEY (SeasonID)
        REFERENCES Seasons(SeasonID),

    CHECK (Quantity > 0),
    CHECK (SellingPrice > 0)
);

SELECT * FROM Sales

/* CREATING TABLE RETURNS */

CREATE TABLE Returns
(
ReturnID BIGINT IDENTITY(1,1) PRIMARY KEY,
SaleID BIGINT NOT NULL,
ReturnDate DATE NOT NULL,
ReturnQuantity INT NOT NULL,
Reason VARCHAR(100),

CONSTRAINT FK_Returns_Sales
FOREIGN KEY (SaleID)
REFERENCES Sales(SaleID),

CONSTRAINT CHK_Returns_Quantity
CHECK (ReturnQuantity > 0)
);

SELECT * FROM Returns;

/* CREATING TABLE INVENTORY */

CREATE TABLE Inventory
(
InventoryID BIGINT IDENTITY(1,1) PRIMARY KEY,
ProductID INT NOT NULL,
StoreID INT NOT NULL,
SeasonID INT NOT NULL,
StockDate DATE NOT NULL,
StockQuantity INT NOT NULL,

CONSTRAINT FK_Inventory_ProductSeasons
FOREIGN KEY (ProductID, SeasonID)
REFERENCES ProductSeasons(ProductID, SeasonID),

CONSTRAINT FK_Inventory_Stores
FOREIGN KEY (StoreID)
REFERENCES Stores(StoreID),

CONSTRAINT CHK_Inventory_Stock
CHECK (StockQuantity >= 0),

CONSTRAINT UQ_Inventory_Record
UNIQUE (ProductID, StoreID, SeasonID, StockDate)
);

SELECT * FROM Inventory;

/* CREATING TABLE ERRORLOG */

CREATE TABLE ErrorLog
(
ErrorID BIGINT IDENTITY(1,1) PRIMARY KEY,
SourceTable VARCHAR(50) NOT NULL,
SourceRecordID VARCHAR(100),
ErrorReason VARCHAR(500) NOT NULL,
RejectedData NVARCHAR(MAX),
RejectedAt DATETIME2 DEFAULT SYSDATETIME()
);

SELECT * FROM ErrorLog;

/* INSERTING VALUES INTO PRODUCTS */

INSERT INTO Products
(SKU, ProductName, Category, Brand, Price)
VALUES
('SKU001', 'Mens Cotton Shirt', 'Men', 'Fashion Hub', 799),
('SKU002', 'Womens Kurti', 'Women', 'Fashion Hub', 999),
('SKU003', 'Denim Jeans', 'Men', 'Fashion Hub', 1499),
('SKU004', 'Ladies Handbag', 'Accessories', 'Fashion Hub', 1299),
('SKU005', 'Summer Dress', 'Women', 'Fashion Hub', 1199);

/* INSERTING VALUES INTO STORES */

INSERT INTO Stores
(StoreName, City, State, Channel)
VALUES
('Sitabuldi Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Dharampeth Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Sadar Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Manish Nagar Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Wardha Road Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Civil Lines Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Hingna Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Kamptee Store', 'Nagpur', 'Maharashtra', 'Offline'),
('Amravati Store', 'Amravati', 'Maharashtra', 'Offline'),
('Wardha Store', 'Wardha', 'Maharashtra', 'Offline'),
('Akola Store', 'Akola', 'Maharashtra', 'Offline'),
('Yavatmal Store', 'Yavatmal', 'Maharashtra', 'Offline'),
('Chandrapur Store', 'Chandrapur', 'Maharashtra', 'Offline'),
('Bhandara Store', 'Bhandara', 'Maharashtra', 'Offline'),
('Gondia Store', 'Gondia', 'Maharashtra', 'Offline'),
('Pune FC Road Store', 'Pune', 'Maharashtra', 'Offline'),
('Pune Hinjewadi Store', 'Pune', 'Maharashtra', 'Offline'),
('Mumbai Andheri Store', 'Mumbai', 'Maharashtra', 'Offline'),
('Mumbai Dadar Store', 'Mumbai', 'Maharashtra', 'Offline'),
('Thane Store', 'Thane', 'Maharashtra', 'Offline'),
('Nashik Store', 'Nashik', 'Maharashtra', 'Offline'),
('Aurangabad Store', 'Aurangabad', 'Maharashtra', 'Offline'),
('Kolhapur Store', 'Kolhapur', 'Maharashtra', 'Offline'),
('Solapur Store', 'Solapur', 'Maharashtra', 'Offline'),
('Jalgaon Store', 'Jalgaon', 'Maharashtra', 'Offline'),
('Nanded Store', 'Nanded', 'Maharashtra', 'Offline'),
('Latur Store', 'Latur', 'Maharashtra', 'Offline'),
('Sangli Store', 'Sangli', 'Maharashtra', 'Offline'),
('Satara Store', 'Satara', 'Maharashtra', 'Offline'),
('Ahmednagar Store', 'Ahmednagar', 'Maharashtra', 'Offline'),
('Ratnagiri Store', 'Ratnagiri', 'Maharashtra', 'Offline'),
('Panvel Store', 'Panvel', 'Maharashtra', 'Offline'),
('Kalyan Store', 'Kalyan', 'Maharashtra', 'Offline'),
('Vasai Store', 'Vasai', 'Maharashtra', 'Offline'),
('Navi Mumbai Store', 'Navi Mumbai', 'Maharashtra', 'Offline'),
('Official Online Store', 'Online', 'India', 'Online');

SELECT * FROM Stores;

SELECT
    Channel,
    COUNT(*) AS TotalStores
FROM Stores
GROUP BY Channel;

/* INSERTING VALUES INTO SEASONS */

INSERT INTO Seasons
(SeasonName, SeasonYear, StartDate, EndDate)
VALUES
('Summer', 2026, '2026-03-01', '2026-06-30'),
('Monsoon', 2026, '2026-07-01', '2026-09-30'),
('Diwali', 2026, '2026-10-01', '2026-11-15'),
('Winter', 2026, '2026-11-16', '2027-02-28'),
('End of Season Sale', 2026, '2026-12-01', '2027-01-15');

SELECT * FROM Seasons;

SELECT COUNT(*) AS TotalSeasons FROM Seasons;

/* INSERTING VALUES INTO PRODUCTSEASONS */

INSERT INTO ProductSeasons
(ProductID, SeasonID)
VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 1),
(3, 4),
(4, 3),
(4, 5),
(5, 1),
(5, 2);

SELECT * FROM ProductSeasons;

SELECT
    p.ProductName,
    s.SeasonName,
    s.SeasonYear
FROM ProductSeasons ps
INNER JOIN Products p
    ON ps.ProductID = p.ProductID
INNER JOIN Seasons s
    ON ps.SeasonID = s.SeasonID;

/* INSERTING VALUES INTO SALES */

INSERT INTO Sales
(InvoiceNumber, ProductID, StoreID, SeasonID,
 SaleDate, Quantity, SellingPrice)
VALUES
('INV1001', 1, 1, 1, '2026-03-10', 2, 799),
('INV1002', 2, 2, 3, '2026-10-15', 1, 999),
('INV1003', 3, 3, 1, '2026-04-20', 2, 1499),
('INV1004', 4, 4, 3, '2026-10-25', 1, 1299),
('INV1005', 5, 5, 1, '2026-05-12', 3, 1199),
('INV1006', 1, 6, 2, '2026-08-15', 2, 799),
('INV1007', 2, 7, 4, '2026-12-10', 2, 999),
('INV1008', 3, 8, 4, '2026-12-15', 1, 1499),
('INV1009', 4, 36, 5, '2026-12-20', 2, 1299),
('INV1010', 5, 36, 2, '2026-09-10', 1, 1199);

SELECT * FROM Sales;

SELECT 
COUNT(*) AS TotalSales,
SUM(Quantity) AS TotalUnitSold,
SUM(Quantity * SellingPrice) AS TotalRevenue
FROM Sales;

/* INSERTING VALUES INTO RETURNS */

INSERT INTO Returns
(SaleID, ReturnDate, ReturnQuantity, Reason)
VALUES
(1, '2026-03-15', 1, 'Size Issue'),
(2, '2026-10-18', 1, 'Damaged Product'),
(4, '2026-10-28', 1, 'Wrong Product'),
(5, '2026-05-18', 1, 'Quality Issue'),
(7, '2026-12-15', 1, 'Size Issue');

SELECT * FROM Returns;

SELECT 
COUNT(*) AS TotalReturns,
SUM(ReturnQuantity) AS TotalReturedUnits
FROM Returns;

/* INSERTING VALUES INTO INVENTORY */

INSERT INTO Inventory
(ProductID, StoreID, SeasonID, StockDate, StockQuantity)
VALUES
(1, 1, 1, '2026-03-31', 100),
(1, 2, 1, '2026-03-31', 80),
(2, 2, 3, '2026-10-31', 50),
(2, 3, 3, '2026-10-31', 60),
(3, 3, 1, '2026-04-30', 75),
(3, 4, 4, '2026-12-31', 90),
(4, 4, 3, '2026-10-31', 40),
(4, 36, 5, '2026-12-31', 70),
(5, 5, 1, '2026-05-31', 65),
(5, 36, 2, '2026-09-30', 55);

SELECT * FROM Inventory;

SELECT
SUM(StockQuantity) AS TotalAvailableStock
FROM Inventory;

SELECT
    p.ProductName,
    SUM(i.StockQuantity) AS TotalStock
FROM Inventory i
INNER JOIN Products p
    ON i.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalStock DESC;

/* INSERTING VALUES INTO ERRORLOG */

INSERT INTO ErrorLog
(
    SourceTable,
    SourceRecordID,
    ErrorReason,
    RejectedData
)
VALUES
(
    'Inventory',
    'TEST001',
    'Negative stock quantity detected',
    '{"ProductID":1,"StoreID":1,"StockQuantity":-10}'
);

SELECT * FROM ErrorLog;

/* FINAL DATABASE VERIFICATION */

SELECT 'Products' AS TableName, COUNT(*) AS TotalRecords FROM Products
UNION ALL
SELECT 'Stores', COUNT(*) FROM Stores
UNION ALL
SELECT 'Seasons', COUNT(*) FROM Seasons
UNION ALL
SELECT 'ProductSeasons', COUNT(*) FROM ProductSeasons
UNION ALL
SELECT 'Sales', COUNT(*) FROM Sales
UNION ALL
SELECT 'Returns', COUNT(*) FROM Returns
UNION ALL
SELECT 'Inventory', COUNT(*) FROM Inventory
UNION ALL
SELECT 'ErrorLog', COUNT(*) FROM ErrorLog;


/* CHECK DATABASE DATA QUALITY */

USE Fashion_Relational_Database;
GO

/* CHECK DUPLICATE PRODUCTS */

SELECT
    SKU,
    COUNT(*) AS DuplicateCount
FROM Products
GROUP BY SKU
HAVING COUNT(*) > 1;

/* CHECK MISSING VALUES */

SELECT *
FROM Products
WHERE SKU IS NULL
   OR ProductName IS NULL
   OR Category IS NULL
   OR Price IS NULL;

/* CHECK ORPHAN RECORD */

SELECT s.*
FROM Sales s
LEFT JOIN Products p
    ON s.ProductID = p.ProductID
WHERE p.ProductID IS NULL;

/* CHECK INCORRECT RETURN QUANTITIES */

SELECT
    r.ReturnID,
    r.SaleID,
    r.ReturnQuantity,
    s.Quantity AS SoldQuantity
FROM Returns r
INNER JOIN Sales s
    ON r.SaleID = s.SaleID
WHERE r.ReturnQuantity > s.Quantity;

/* CHECK NEGATIVE INVENTORY */

SELECT *
FROM Inventory
WHERE StockQuantity < 0;

/* CALCULATE BUSSINESS KPIs */

/* TOTAL REVENUE */

SELECT
    SUM(Quantity * SellingPrice) AS TotalRevenue,
    SUM(Quantity) AS TotalUnitsSold,
    COUNT(*) AS TotalTransactions
FROM Sales;

/* RETURN RATE */

SELECT
    SUM(r.ReturnQuantity) AS ReturnedUnits,
    SUM(s.Quantity) AS TotalUnitsSold,
    CAST(
        SUM(r.ReturnQuantity) * 100.0 /
        SUM(s.Quantity)
        AS DECIMAL(10,2)
    ) AS ReturnRate
FROM Returns r
INNER JOIN Sales s
    ON r.SaleID = s.SaleID;

/* SELL-THROUGH RATE */

SELECT
    SUM(s.Quantity) AS UnitsSold,
    SUM(i.StockQuantity) AS EndingStock,
    CAST(
        SUM(s.Quantity) * 100.0 /
        (SUM(s.Quantity) + SUM(i.StockQuantity))
        AS DECIMAL(10,2)
    ) AS SellThroughRate
FROM Sales s
CROSS JOIN
(
    SELECT SUM(StockQuantity) AS StockQuantity
    FROM Inventory
) i;

/* MONTHLY SALES ANALYSIS */

/* FIRST MONTHLY SALES REPORT */

SELECT
    YEAR(SaleDate) AS SalesYear,
    MONTH(SaleDate) AS SalesMonth,
    COUNT(*) AS TotalTransactions,
    SUM(Quantity) AS TotalUnitsSold,
    SUM(Quantity * SellingPrice) AS TotalRevenue
FROM Sales
GROUP BY
    YEAR(SaleDate),
    MONTH(SaleDate)
ORDER BY
    SalesYear,
    SalesMonth;

/* CORRECTION TO EARLIER KPI */

SELECT
    (SELECT SUM(ReturnQuantity) FROM Returns)
    * 100.0 /
    (SELECT SUM(Quantity) FROM Sales)
    AS ReturnRate;

/* STORE-WISE SALES PERFORMANCE */

SELECT
    st.StoreID,
    st.StoreName,
    st.City,
    COUNT(s.SaleID) AS TotalTransactions,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Stores st
INNER JOIN Sales s
    ON st.StoreID = s.StoreID
GROUP BY
    st.StoreID,
    st.StoreName,
    st.City
ORDER BY
    TotalRevenue DESC;

/* TOP 5 BEST-SELLING PRODUCTS */

SELECT TOP 5
    p.ProductID,
    p.ProductName,
    p.Category,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY
    p.ProductID,
    p.ProductName,
    p.Category
ORDER BY
    TotalUnitsSold DESC;

/* CATEGORY WISE REVENUE ANALYSIS */

SELECT
    p.Category,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY p.Category
ORDER BY TotalRevenue DESC;

/* SEASON-WISE SALES ANALYSIS */

SELECT
    se.SeasonName,
    se.SeasonYear,
    COUNT(s.SaleID) AS TotalTransactions,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Seasons se
INNER JOIN Sales s
    ON se.SeasonID = s.SeasonID
GROUP BY se.SeasonName, se.SeasonYear
ORDER BY TotalRevenue DESC;

/* PRODUCT RETURN ANALYSIS */

SELECT
    p.ProductName,
    SUM(r.ReturnQuantity) AS TotalReturnedUnits,
    COUNT(r.ReturnID) AS TotalReturnTransactions
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
INNER JOIN Returns r
    ON s.SaleID = r.SaleID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalReturnedUnits DESC;

/* STORE-WISE INVENTORY ANALYSIS */

SELECT
    st.StoreName,
    st.City,
    SUM(i.StockQuantity) AS TotalAvailableStock,
    COUNT(DISTINCT i.ProductID) AS TotalProducts
FROM Stores st
INNER JOIN Inventory i
    ON st.StoreID = i.StoreID
GROUP BY st.StoreID, st.StoreName, st.City
ORDER BY TotalAvailableStock DESC;

/* PRODUCTS WITH NO SALES */

SELECT
    p.ProductID,
    p.ProductName,
    p.Category,
    p.Price
FROM Products p
LEFT JOIN Sales s
    ON p.ProductID = s.ProductID
WHERE s.SaleID IS NULL;

/* HIGH-VALUE SALES TRANSACTIONS */

SELECT
    s.SaleID,
    s.InvoiceNumber,
    p.ProductName,
    s.Quantity,
    s.SellingPrice,
    (s.Quantity * s.SellingPrice) AS TotalAmount
FROM Sales s
INNER JOIN Products p
    ON s.ProductID = p.ProductID
WHERE (s.Quantity * s.SellingPrice) > 2000
ORDER BY TotalAmount DESC;

/* SALES CLASSIFICATION USING CASE */

SELECT
    SaleID,
    InvoiceNumber,
    Quantity * SellingPrice AS TotalAmount,
    CASE
        WHEN Quantity * SellingPrice >= 2500 THEN 'High Value'
        WHEN Quantity * SellingPrice >= 1500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS SalesCategory
FROM Sales
ORDER BY TotalAmount DESC;

/* RUNNING TOTAL OF SALES REVENUE */

SELECT
    SaleID,
    InvoiceNumber,
    SaleDate,
    Quantity * SellingPrice AS SaleRevenue,
    SUM(Quantity * SellingPrice) OVER (
        ORDER BY SaleDate, SaleID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotalRevenue
FROM Sales
ORDER BY SaleDate, SaleID;

/* RANK PRODUCTS BY REVENUE */

SELECT
    p.ProductName,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue,
    RANK() OVER (
        ORDER BY SUM(s.Quantity * s.SellingPrice) DESC
    ) AS RevenueRank
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY p.ProductID, p.ProductName;

/* COMPARE CURRENT MONTH SALES WITH PREVIOUS MONTH (LAG) */

WITH MonthlySales AS
(
    SELECT
        YEAR(SaleDate) AS SalesYear,
        MONTH(SaleDate) AS SalesMonth,
        SUM(Quantity * SellingPrice) AS MonthlyRevenue
    FROM Sales
    GROUP BY YEAR(SaleDate), MONTH(SaleDate)
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    LAG(MonthlyRevenue) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS PreviousMonthRevenue,
    MonthlyRevenue - LAG(MonthlyRevenue) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS RevenueDifference
FROM MonthlySales
ORDER BY SalesYear, SalesMonth;

use Fashion_Relational_Database;

/* FIND PRODUCTS WITH ABOVE-AVERAGE REVENUE */

WITH ProductRevenue AS
(
    SELECT
        p.ProductID,
        p.ProductName,
        SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
    FROM Products p
    INNER JOIN Sales s
        ON p.ProductID = s.ProductID
    GROUP BY p.ProductID, p.ProductName
)
SELECT
    ProductName,
    TotalRevenue
FROM ProductRevenue
WHERE TotalRevenue >
(
    SELECT AVG(TotalRevenue)
    FROM ProductRevenue
)
ORDER BY TotalRevenue DESC;

/* SALES WITH RETURN STATUS */

SELECT
    s.SaleID,
    s.InvoiceNumber,
    p.ProductName,
    s.Quantity AS SoldQuantity,
    CASE
        WHEN EXISTS
        (
            SELECT 1
            FROM Returns r
            WHERE r.SaleID = s.SaleID
        )
        THEN 'Returned'
        ELSE 'Not Returned'
    END AS ReturnStatus
FROM Sales s
INNER JOIN Products p
    ON s.ProductID = p.ProductID
ORDER BY s.SaleID;

/* CALCULATE NET REVENUE AFTER RETURNS */

SELECT
    SUM(s.Quantity * s.SellingPrice) AS GrossRevenue,
    SUM(
        COALESCE(r.ReturnQuantity, 0) * s.SellingPrice
    ) AS ReturnedValue,
    SUM(s.Quantity * s.SellingPrice)
    -
    SUM(
        COALESCE(r.ReturnQuantity, 0) * s.SellingPrice
    ) AS NetRevenue
FROM Sales s
LEFT JOIN
(
    SELECT
        SaleID,
        SUM(ReturnQuantity) AS ReturnQuantity
    FROM Returns
    GROUP BY SaleID
) r
    ON s.SaleID = r.SaleID;

/* ONLINE VS OFFLINE SALES PERFORMANCE */

SELECT
    st.Channel,
    COUNT(s.SaleID) AS TotalTransactions,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Stores st
INNER JOIN Sales s
    ON st.StoreID = s.StoreID
GROUP BY st.Channel
ORDER BY TotalRevenue DESC;

/* FIRST SQL VIEW */

CREATE VIEW vw_ProductSalesSummary
AS
SELECT
    p.ProductID,
    p.ProductName,
    p.Category,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY
    p.ProductID,
    p.ProductName,
    p.Category;


SELECT * FROM vw_ProductSalesSummary;

/* STORE-WISE SALES VIEW */

CREATE VIEW vw_StoreSalesSummary
AS
SELECT
    st.StoreID,
    st.StoreName,
    st.City,
    st.Channel,
    COUNT(s.SaleID) AS TotalTransactions,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Stores st
INNER JOIN Sales s
    ON st.StoreID = s.StoreID
GROUP BY
    st.StoreID,
    st.StoreName,
    st.City,
    st.Channel;


SELECT * FROM vw_StoreSalesSummary;

/* MONTHLY SALES VIEW */

CREATE VIEW vw_MonthlySalesSummary
AS
SELECT
    YEAR(SaleDate) AS SalesYear,
    MONTH(SaleDate) AS SalesMonth,
    COUNT(*) AS TotalTransactions,
    SUM(Quantity) AS TotalUnitsSold,
    SUM(Quantity * SellingPrice) AS TotalRevenue
FROM Sales
GROUP BY
    YEAR(SaleDate),
    MONTH(SaleDate);


SELECT *
FROM vw_MonthlySalesSummary
ORDER BY SalesYear, SalesMonth;

/* STORED PROCEDURE */

CREATE PROCEDURE sp_MonthlySalesReport
    @ReportYear INT
AS
BEGIN
    SELECT
        YEAR(SaleDate) AS SalesYear,
        MONTH(SaleDate) AS SalesMonth,
        COUNT(*) AS TotalTransactions,
        SUM(Quantity) AS TotalUnitsSold,
        SUM(Quantity * SellingPrice) AS TotalRevenue
    FROM Sales
    WHERE YEAR(SaleDate) = @ReportYear
    GROUP BY
        YEAR(SaleDate),
        MONTH(SaleDate)
    ORDER BY
        SalesMonth;
END;


EXEC sp_MonthlySalesReport @ReportYear = 2026;

/* AUDIT LOG TABLE */

CREATE TABLE ProductAuditLog
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    NewPrice DECIMAL(10,2),
    ChangeDate DATETIME2 DEFAULT SYSDATETIME(),
    ActionType VARCHAR(20)
);

/* UPDATE TRIGGER */

CREATE TRIGGER trg_ProductPriceAudit
ON Products
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO ProductAuditLog
    (
        ProductID,
        OldPrice,
        NewPrice,
        ActionType
    )
    SELECT
        i.ProductID,
        d.Price,
        i.Price,
        'UPDATE'
    FROM inserted i
    INNER JOIN deleted d
        ON i.ProductID = d.ProductID
    WHERE i.Price <> d.Price;
END;

/* TEST AUDIT TRIGGER */

UPDATE Products
SET Price = 850
WHERE ProductID = 1;


SELECT * FROM ProductAuditLog;

/* INDEX ON SALES TABLE */

CREATE NONCLUSTERED INDEX IX_Sales_SaleDate
ON Sales (SaleDate);


EXEC sp_helpindex 'Sales';

/* INDEX ON PRODUCTID */

CREATE NONCLUSTERED INDEX IX_Sales_ProductID
ON Sales (ProductID);


EXEC sp_helpindex 'Sales';

/* MEASURE QUERY PERFORMANCE */

SET STATISTICS TIME ON;
SET STATISTICS IO ON;


SELECT
    SaleID,
    InvoiceNumber,
    SaleDate,
    Quantity,
    SellingPrice
FROM Sales
WHERE SaleDate BETWEEN '2026-03-01' AND '2026-12-31';

/* COMPARE PERFORMANCE BEFORE AND AFTER INDEX */

DROP INDEX IX_Sales_SaleDate ON Sales;


SET STATISTICS TIME ON;
SET STATISTICS IO ON;

SELECT
    SaleID,
    InvoiceNumber,
    SaleDate,
    Quantity,
    SellingPrice
FROM Sales
WHERE SaleDate BETWEEN '2026-03-01' AND '2026-12-31';

/* RECREATE SALES DATA INDEX */

CREATE NONCLUSTERED INDEX IX_Sales_SaleDate
ON Sales (SaleDate);


SELECT
    SaleID,
    InvoiceNumber,
    SaleDate,
    Quantity,
    SellingPrice
FROM Sales
WHERE SaleDate BETWEEN '2026-03-01' AND '2026-12-31';

/* GENERATE LARGE DATASET */

SELECT COUNT(*) AS TotalSalesRecords
FROM Sales;

/* INCREASE SALES DATA TO 5X */

;WITH Numbers AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM Numbers
    WHERE n < 40
)
INSERT INTO Sales
(
    InvoiceNumber,
    ProductID,
    StoreID,
    SeasonID,
    SaleDate,
    Quantity,
    SellingPrice
)
SELECT
    'INV2' + RIGHT('000' + CAST(n AS VARCHAR(3)), 3),
    ((n - 1) % 5) + 1,
    ((n - 1) % 35) + 1,
    ((n - 1) % 5) + 1,
    CASE ((n - 1) % 5) + 1
        WHEN 1 THEN DATEADD(DAY, n - 1, '2026-03-01')
        WHEN 2 THEN DATEADD(DAY, n - 1, '2026-07-01')
        WHEN 3 THEN DATEADD(DAY, n - 1, '2026-10-01')
        WHEN 4 THEN DATEADD(DAY, n - 1, '2026-12-01')
        WHEN 5 THEN DATEADD(DAY, n - 1, '2026-12-01')
    END,
    ((n - 1) % 5) + 1,
    p.Price
FROM Numbers
INNER JOIN Products p
    ON p.ProductID = ((Numbers.n - 1) % 5) + 1
OPTION (MAXRECURSION 100);


SELECT COUNT(*) AS TotalSalesRecords
FROM Sales;

/* VERIFY 5X DATASET */

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT ProductID) AS TotalProducts,
    COUNT(DISTINCT StoreID) AS TotalStores,
    MIN(SaleDate) AS FirstSaleDate,
    MAX(SaleDate) AS LastSaleDate
FROM Sales;

/* TEST QUERY PERFORMANCE ON LARGER DATASET */

SET STATISTICS TIME ON;
SET STATISTICS IO ON;

SELECT
    p.ProductName,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;

/* CREATING A COVERING INDEX */

CREATE NONCLUSTERED INDEX IX_Sales_Product_Covering
ON Sales (ProductID)
INCLUDE (Quantity, SellingPrice);

EXEC sp_helpindex 'Sales';

/* PERFORMANCE TESTING */

SET STATISTICS TIME ON;
SET STATISTICS IO ON;

SELECT
    p.ProductName,
    SUM(s.Quantity) AS TotalUnitsSold,
    SUM(s.Quantity * s.SellingPrice) AS TotalRevenue
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;

/* CHECKING ALL SALES INDEXES */

EXEC sp_helpindex 'Sales';

/* CHECKING DATABASE INTEGRITY */

DBCC CHECKDB ('Fashion_Relational_Database')
WITH NO_INFOMSGS;


/* VERIFY FOREIGN KEY RELATIONSHIPS */

SELECT
    'Sales - Products' AS Relationship,
    COUNT(*) AS OrphanRecords
FROM Sales s
LEFT JOIN Products p
    ON s.ProductID = p.ProductID
WHERE p.ProductID IS NULL

UNION ALL

SELECT
    'Sales - Stores',
    COUNT(*)
FROM Sales s
LEFT JOIN Stores st
    ON s.StoreID = st.StoreID
WHERE st.StoreID IS NULL

UNION ALL

SELECT
    'Sales - Seasons',
    COUNT(*)
FROM Sales s
LEFT JOIN Seasons se
    ON s.SeasonID = se.SeasonID
WHERE se.SeasonID IS NULL

UNION ALL

SELECT
    'Returns - Sales',
    COUNT(*)
FROM Returns r
LEFT JOIN Sales s
    ON r.SaleID = s.SaleID
WHERE s.SaleID IS NULL;

/* FINAL DATABASE TABLE VERIFICATION */

USE Fashion_Relational_Database;

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

/* FINAL PROJECT SUMMARY */

SELECT
    (SELECT COUNT(*) FROM Products) AS TotalProducts,
    (SELECT COUNT(*) FROM Stores) AS TotalStores,
    (SELECT COUNT(*) FROM Seasons) AS TotalSeasons,
    (SELECT COUNT(*) FROM Sales) AS TotalSales,
    (SELECT COUNT(*) FROM Returns) AS TotalReturns,
    (SELECT COUNT(*) FROM Inventory) AS InventoryRecords,
    (SELECT COUNT(*) FROM ProductAuditLog) AS AuditRecords;


