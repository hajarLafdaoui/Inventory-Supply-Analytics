SELECT 
    p.ProductName,
    p.Category,
    SUM(f.OrderedQty) / NULLIF(AVG(f.StockOnHand), 0) AS StockTurnoverRate
FROM FactInventory f
JOIN DimProduct p ON f.ProductID = p.ProductID
GROUP BY p.ProductName, p.Category
ORDER BY StockTurnoverRate DESC;

SELECT 
    p.ProductName,
    ISNULL(COUNT(CASE WHEN f.StockOnHand = 0 THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0), 0) AS OutOfStockPercent
FROM FactInventory f
JOIN DimProduct p ON f.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY OutOfStockPercent DESC;

SELECT 
    s.SupplierName,
    AVG(f.DaysToDeliver) AS AvgActualDays,
    AVG(s.LeadTimeDays) AS AvgPromisedDays,
    AVG(f.DaysToDeliver - s.LeadTimeDays) AS AvgDelayDays
FROM FactInventory f
JOIN DimSupplier s ON f.SupplierID = s.SupplierID
GROUP BY s.SupplierName
ORDER BY AvgDelayDays DESC;

SELECT 
    p.Category,
    SUM(f.StockOnHand * p.UnitCost) AS TotalInventoryValue,
    SUM(CASE WHEN f.StockOnHand = 0 THEN f.OrderedQty ELSE 0 END) AS LostSalesQty
FROM FactInventory f
JOIN DimProduct p ON f.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalInventoryValue DESC;