USE session02;
DROP TABLE IF EXISTS CUSTOMERS; 

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100) NULL,  -- Thêm NULL
    Age INT check (age > 0 )  -- Thêm điều kiện check
);