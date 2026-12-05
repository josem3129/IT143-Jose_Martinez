-- Baseline 
SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    AccountNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE AccountNumber = N'10-4020-000676';


-- index created from Missing Index Details 
CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_AccountNumber
ON Sales.SalesOrderHeader (AccountNumber)
INCLUDE (OrderDate, CustomerID, TotalDue);


-- Re-run query after index creation to compare Estimated Subtree Cost and runtime
SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    AccountNumber,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE AccountNumber = N'10-4020-000676';
