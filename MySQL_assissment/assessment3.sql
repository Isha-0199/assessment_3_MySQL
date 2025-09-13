CREATE DATABASE bank_db;
USE bank_db;

CREATE TABLE Bank (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    branch_city VARCHAR(50)
);
CREATE TABLE Account_Holder (
    acc_holder_id INT PRIMARY KEY,
    account_no INT UNIQUE,
    acc_holder_name VARCHAR(100),
    city VARCHAR(50),
    contact VARCHAR(15),
    date_created DATE,
    acc_status VARCHAR(20),      --
    acc_type VARCHAR(20),        
    balance INT
);

CREATE TABLE Loan (
    loan_no INT PRIMARY KEY,
    branch_id INT,
    acc_holder_id INT,
    loan_amount INT,
    loan_type VARCHAR(50),
    FOREIGN KEY (branch_id) REFERENCES Bank(branch_id),
    FOREIGN KEY (acc_holder_id) REFERENCES Account_Holder(acc_holder_id)
);

INSERT INTO Bank 
(branch_id, branch_name, branch_city)
VALUES
(101, 'Main Branch', 'Mumbai'),
(102, 'City Branch', 'Pune'),
(103, 'Market Branch', 'Delhi'),
(104, 'College Branch', 'Ahmedabad'),
(105, 'Station Branch', 'Surat');

INSERT INTO Account_Holder 
(acc_holder_id, account_no, acc_holder_name, city, contact, date_created, acc_status, acc_type, balance)
VALUES
(1, 1001, 'Ravi Kumar', 'Mumbai', '9876543210', '2025-08-10', 'Active', 'Savings', 5000),
(2, 1002, 'Anita Sharma', 'Mumbai', '9123456780', '2025-08-18', 'Active', 'Current', 3000),
(3, 1003, 'Suresh Patil', 'Pune', '9988776655', '2025-07-20', 'Active', 'Savings', 7000),
(4, 1004, 'Priya Mehta', 'Ahmedabad', '9811122233', '2025-08-25', 'Active', 'Current', 4000),
(5, 1005, 'Karan Joshi', 'Surat', '9900011122', '2025-08-05', 'Active', 'Savings', 6500);


INSERT INTO Loan 
(loan_no, branch_id, acc_holder_id, loan_amount, loan_type)
VALUES
(201, 101, 1, 20000, 'Home'),
(202, 101, 2, 15000, 'Car'),
(203, 102, 3, 25000, 'Education'),
(204, 104, 4, 30000, 'Personal'),
(205, 105, 5, 18000, 'Gold');


SELECT * FROM Bank ;
SELECT * FROM Account_Holder;
SELECT * FROM Loan;

-- Debit from Account A
UPDATE Account_Holder
SET balance = balance - 100
WHERE account_no = 1001;

-- Credit to Account B
UPDATE Account_Holder
SET balance = balance + 100
WHERE account_no = 1002;

-- related from the same city
SELECT *
FROM Account_Holder a1
WHERE EXISTS (
    SELECT * 
    FROM Account_Holder a2
    WHERE a1.city = a2.city
      AND a1.acc_holder_id <> a2.acc_holder_id
);

-- fetch account number and account holder name, whose accounts were created after 15th of any month
SELECT account_no, acc_holder_name
FROM Account_Holder
WHERE DAY(date_created) > 15;

-- to display the city name and count the branches in that city. Give the count of branches an alias name of Count_Branch.

SELECT branch_city AS city_name,
       COUNT(branch_id) AS Count_Branch
FROM Bank
GROUP BY branch_city;

-- to display the account holder’s id, account holder’s name, branch id, and loan amount for people who have taken loans.

SELECT a.acc_holder_id,
       a.acc_holder_name,
       l.branch_id,
       l.loan_amount
FROM Account_Holder AS a
INNER JOIN Loan AS l
ON a.acc_holder_id = l.acc_holder_id;






