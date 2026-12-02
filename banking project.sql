CREATE DATABASE Banking_Analysis;
Use Banking_Analysis;
SHOW DATABASES;

USE Banking_Analysis;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Phone VARCHAR(15)
);
SHOW TABLES;
DESCRIBE Customers;
USE Banking_Analysis;

CREATE TABLE Accounts (
    Account_ID INT PRIMARY KEY,
    Customer_ID INT,
    Account_Type VARCHAR(30),
    Balance DECIMAL(12,2),
    Account_Status VARCHAR(20),
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);
SHOW TABLES;

CREATE TABLE Transactions (
    Transaction_ID INT PRIMARY KEY,
    Account_ID INT,
    Transaction_Date DATE,
    Transaction_Type VARCHAR(30),
    Amount DECIMAL(12,2),
    Transaction_Status VARCHAR(20),
    FOREIGN KEY (Account_ID)
    REFERENCES Accounts(Account_ID)
);
SHOW TABLES;


DESCRIBE Customers;
DESCRIBE Accounts;
DESCRIBE Transactions;
SHOW CREATE TABLE Accounts;

USE Banking_Analysis;

INSERT INTO Customers
(Customer_ID, Customer_Name, Age, Gender, City, Phone)
VALUES
(101, 'Arun', 25, 'Male', 'Salem', '9876543210'),
(102, 'Priya', 23, 'Female', 'Erode', '9876543211'),
(103, 'Kavin', 28, 'Male', 'Chennai', '9876543212'),
(104, 'Divya', 24, 'Female', 'Coimbatore', '9876543213'),
(105, 'Rahul', 30, 'Male', 'Bangalore', '9876543214');
SELECT * FROM Customers;
INSERT INTO Accounts
(Account_ID, Customer_ID, Account_Type, Balance, Account_Status)
VALUES
(1001, 101, 'Savings', 25000.00, 'Active'),
(1002, 102, 'Current', 50000.00, 'Active'),
(1003, 103, 'Savings', 15000.00, 'Active'),
(1004, 104, 'Savings', 35000.00, 'Active'),
(1005, 105, 'Current', 75000.00, 'Inactive');
SELECT * FROM Accounts;
INSERT INTO Transactions
(Transaction_ID, Account_ID, Transaction_Date,
Transaction_Type, Amount, Transaction_Status)
VALUES
(2001, 1001, '2026-01-05', 'Deposit', 10000, 'Success'),
(2002, 1002, '2026-01-08', 'Withdrawal', 5000, 'Success'),
(2003, 1003, '2026-01-10', 'Transfer', 3000, 'Success'),
(2004, 1004, '2026-01-12', 'Deposit', 15000, 'Success'),
(2005, 1005, '2026-01-15', 'Withdrawal', 7000, 'Failed'),
(2006, 1001, '2026-02-02', 'Transfer', 2500, 'Success'),
(2007, 1002, '2026-02-05', 'Deposit', 20000, 'Success'),
(2008, 1003, '2026-02-10', 'Withdrawal', 4000, 'Success'),
(2009, 1004, '2026-02-15', 'Transfer', 6000, 'Pending'),
(2010, 1005, '2026-02-20', 'Deposit', 12000, 'Success');
SELECT * FROM Transactions;
SELECT * FROM Customers;
SELECT Customer_Name, City
FROM Customers;
SELECT Transaction_ID, Transaction_Type, Amount
FROM Transactions;
SELECT DISTINCT Transaction_Type
FROM Transactions;
SELECT DISTINCT City
FROM Customers;
SELECT DISTINCT Transaction_Status
FROM Transactions;
SELECT DISTINCT Account_Type
FROM Accounts;

SELECT *
FROM Customers
WHERE City = 'Salem';
SELECT *
FROM Transactions
WHERE Amount > 10000;
SELECT *
FROM Transactions
WHERE Transaction_Status = 'Success';
SELECT *
FROM Transactions
ORDER BY Amount DESC;
SELECT *
FROM Customers
WHERE City = 'Erode'
AND Gender = 'Female';
SELECT *
FROM Transactions
WHERE Transaction_Status = 'Success'
AND Amount > 5000;
SELECT *
FROM Customers
WHERE City = 'Salem'
OR City = 'Erode';
SELECT *
FROM Transactions
WHERE Transaction_Status = 'Failed'
OR Transaction_Status = 'Pending';
SELECT *
FROM Accounts
ORDER BY Balance DESC;
SELECT *
FROM Accounts
ORDER BY Balance ASC;
SELECT *
FROM Transactions
ORDER BY Amount DESC;

UPDATE Customers
SET City = 'Erode'
WHERE Customer_ID = 101;
SELECT * FROM Customers;

SELECT SUM(Amount)
FROM Transactions;
SELECT COUNT(*)
FROM Transactions;
SELECT AVG(Amount)
FROM Transactions;
SELECT MAX(Amount)
FROM Transactions;
SELECT MIN(Amount)
FROM Transactions;

SELECT Transaction_Type, SUM(Amount)
FROM Transactions
GROUP BY Transaction_Type;
SELECT Transaction_Type, COUNT(*)
FROM Transactions
GROUP BY Transaction_Type;
SELECT Transaction_Type, AVG(Amount)
FROM Transactions
GROUP BY Transaction_Type;
SELECT Transaction_Type, MAX(Amount)
FROM Transactions
GROUP BY Transaction_Type;
SELECT Transaction_Type, MIN(Amount)
FROM Transactions
GROUP BY Transaction_Type;
SELECT Transaction_Type, SUM(Amount)
FROM Transactions
GROUP BY Transaction_Type
HAVING SUM(Amount) > 10000;
SELECT Transaction_Type, COUNT(*)
FROM Transactions
GROUP BY Transaction_Type
HAVING COUNT(*) >= 3;

SELECT
    Customers.Customer_ID,
    Customers.Customer_Name,
    Accounts.Account_ID,
    Accounts.Account_Type
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID;
SELECT
    Accounts.Account_ID,
    Accounts.Account_Type,
    Transactions.Transaction_ID,
    Transactions.Transaction_Type,
    Transactions.Amount
FROM Accounts
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID;
SELECT
    Customers.Customer_Name,
    Accounts.Account_Type,
    Transactions.Transaction_Type,
    Transactions.Amount,
    Transactions.Transaction_Status
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID;
SELECT
    Customers.Customer_ID,
    Customers.Customer_Name,
    Accounts.Account_ID,
    Accounts.Account_Type
FROM Customers
LEFT JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID;
SELECT
    Customers.Customer_ID,
    Customers.Customer_Name,
    Accounts.Account_ID,
    Accounts.Account_Type
FROM Customers
RIGHT JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID;
SELECT
    Customers.Customer_Name,
    Transactions.Transaction_Type,
    Transactions.Amount,
    Transactions.Transaction_Status
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID
WHERE Transactions.Transaction_Status = 'Success';
SELECT
    Customers.Customer_Name,
    Transactions.Transaction_Type,
    Transactions.Amount
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID
ORDER BY Transactions.Amount DESC;
SELECT
    Customers.Customer_Name,
    SUM(Transactions.Amount) AS Total_Transaction
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID
GROUP BY Customers.Customer_Name;
SELECT
    Customers.Customer_Name,
    SUM(Transactions.Amount) AS Total_Transaction
FROM Customers
INNER JOIN Accounts
ON Customers.Customer_ID = Accounts.Customer_ID
INNER JOIN Transactions
ON Accounts.Account_ID = Transactions.Account_ID
GROUP BY Customers.Customer_Name
HAVING SUM(Transactions.Amount) > 10000;

SELECT *
FROM Transactions
WHERE Amount > (
    SELECT AVG(Amount)
    FROM Transactions
);
SELECT AVG(Amount)
FROM Transactions;
SELECT *
FROM Transactions
WHERE Amount > 8450;
SELECT *
FROM Transactions
WHERE Amount = (
    SELECT MAX(Amount)
    FROM Transactions
);
SELECT *
FROM Transactions
WHERE Amount = (
    SELECT MIN(Amount)
    FROM Transactions
);
SELECT *
FROM Customers
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Accounts
    WHERE Account_Type = 'Savings'
);
SELECT
    Transaction_ID,
    Amount,
    CASE
        WHEN Amount >= 15000 THEN 'High'
        WHEN Amount >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS Transaction_Category
FROM Transactions;

SELECT
    Transaction_ID,
    Transaction_Status,
    CASE
        WHEN Transaction_Status = 'Success' THEN 'Completed'
        WHEN Transaction_Status = 'Failed' THEN 'Unsuccessful'
        ELSE 'Waiting'
    END AS Status_Category
FROM Transactions;
SELECT
    CASE
        WHEN Amount >= 15000 THEN 'High'
        WHEN Amount >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS Transaction_Category,
    COUNT(*) AS Total_Transactions
FROM Transactions
GROUP BY Transaction_Category;
SELECT
    Transaction_ID,
    Transaction_Date,
    YEAR(Transaction_Date) AS Transaction_Year
FROM Transactions;
SELECT
    Transaction_ID,
    Transaction_Date,
    MONTH(Transaction_Date) AS Transaction_Month
FROM Transactions;
SELECT
    Transaction_ID,
    Transaction_Date,
    MONTHNAME(Transaction_Date) AS Month_Name
FROM Transactions;
SELECT
    Transaction_ID,
    Transaction_Date,
    DAY(Transaction_Date) AS Transaction_Day
FROM Transactions;
SELECT CURDATE();
SELECT
    Transaction_ID,
    Transaction_Date,
    DATEDIFF('2026-03-01', Transaction_Date) AS Days_Difference
FROM Transactions;
SELECT
    Transaction_ID,
    DATE_FORMAT(Transaction_Date, '%d-%m-%Y') AS Formatted_Date
FROM Transactions;

SELECT
    MONTHNAME(Transaction_Date) AS Month_Name,
    SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY MONTH(Transaction_Date), MONTHNAME(Transaction_Date)
ORDER BY MONTH(Transaction_Date);
SELECT
    Transaction_Status,
    COUNT(*) AS Total_Count,
    SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY Transaction_Status;
SELECT
    COUNT(CASE WHEN Transaction_Status = 'Success' THEN 1 END) AS Successful_Transactions,
    COUNT(CASE WHEN Transaction_Status = 'Failed' THEN 1 END) AS Failed_Transactions,
    COUNT(CASE WHEN Transaction_Status = 'Pending' THEN 1 END) AS Pending_Transactions
FROM Transactions;
SELECT
    Account_Status,
    COUNT(*) AS Total_Accounts
FROM Accounts
GROUP BY Account_Status;
SELECT
    Customer_Name,
    Age,
    CASE
        WHEN Age < 25 THEN 'Young'
        WHEN Age BETWEEN 25 AND 29 THEN 'Adult'
        ELSE 'Senior'
    END AS Age_Category
FROM Customers;
SELECT
    C.Customer_Name,
    T.Transaction_Date,
    T.Transaction_Type,
    T.Amount,
    T.Transaction_Status
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID
INNER JOIN Transactions T
ON A.Account_ID = T.Account_ID
ORDER BY T.Transaction_Date;


SELECT COUNT(*) AS Total_Customers
FROM Customers;

SELECT COUNT(*) AS Total_Accounts
FROM Accounts;

SELECT COUNT(*) AS Total_Transactions
FROM Transactions;

SELECT SUM(Amount) AS Total_Transaction_Amount
FROM Transactions;

SELECT COUNT(*) AS Successful_Transactions
FROM Transactions
WHERE Transaction_Status = 'Success';

SELECT COUNT(*) AS Failed_Transactions
FROM Transactions
WHERE Transaction_Status = 'Failed';

SELECT COUNT(*) AS Pending_Transactions
FROM Transactions
WHERE Transaction_Status = 'Pending';

SELECT SUM(Amount) AS Total_Deposit_Amount
FROM Transactions
WHERE Transaction_Type = 'Deposit';

SELECT SUM(Amount) AS Total_Withdrawal_Amount
FROM Transactions
WHERE Transaction_Type = 'Withdrawal';

SELECT SUM(Amount) AS Total_Transfer_Amount
FROM Transactions
WHERE Transaction_Type = 'Transfer';

SELECT MAX(Amount) AS Highest_Transaction
FROM Transactions;
SELECT MIN(Amount) AS Lowest_Transaction
FROM Transactions;
SELECT AVG(Amount) AS Average_Transaction
FROM Transactions;
SELECT
    Transaction_Type,
    COUNT(*) AS Total_Count
FROM Transactions
GROUP BY Transaction_Type;
SELECT
    Transaction_Status,
    COUNT(*) AS Total_Count
FROM Transactions
GROUP BY Transaction_Status;

SELECT
    C.Customer_Name,
    A.Account_ID,
    A.Account_Type
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID;
SELECT
    C.Customer_Name,
    SUM(T.Amount) AS Total_Transaction
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID
INNER JOIN Transactions T
ON A.Account_ID = T.Account_ID
GROUP BY C.Customer_ID, C.Customer_Name;
SELECT
    C.Customer_Name,
    SUM(T.Amount) AS Total_Transaction
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID
INNER JOIN Transactions T
ON A.Account_ID = T.Account_ID
GROUP BY C.Customer_ID, C.Customer_Name
ORDER BY Total_Transaction DESC
LIMIT 1;
SELECT COUNT(*) AS Active_Accounts
FROM Accounts
WHERE Account_Status = 'Active';
SELECT
    Account_Type,
    SUM(Balance) AS Total_Balance
FROM Accounts
GROUP BY Account_Type;

SELECT
    MONTHNAME(Transaction_Date) AS Month_Name,
    SUM(Amount) AS Monthly_Amount
FROM Transactions
GROUP BY MONTH(Transaction_Date), MONTHNAME(Transaction_Date)
ORDER BY MONTH(Transaction_Date);
SELECT SUM(Amount) AS Successful_Amount
FROM Transactions
WHERE Transaction_Status = 'Success';
SELECT *
FROM Transactions
WHERE Transaction_Status = 'Failed';
SELECT
    C.Customer_Name,
    A.Account_Type
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID
WHERE A.Account_Type = 'Savings';	
SELECT
    C.Customer_Name,
    T.Transaction_Status,
    COUNT(*) AS Total_Transactions
FROM Customers C
INNER JOIN Accounts A
ON C.Customer_ID = A.Customer_ID
INNER JOIN Transactions T
ON A.Account_ID = T.Account_ID
GROUP BY C.Customer_ID, C.Customer_Name, T.Transaction_Status
ORDER BY C.Customer_Name;



SHOW TABLES;








