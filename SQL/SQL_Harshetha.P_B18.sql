CREATE DATABASE MyAssignment;
USE MyAssignment;
CREATE TABLE Students (
    Name VARCHAR(50),
    CollegeName VARCHAR(50),
    Branch VARCHAR(20),
    College_Fees INT
);
CREATE TABLE Books (
    Name VARCHAR(50),
    BookPublished VARCHAR(100),
    Units INT,
    Price INT,
    Discount FLOAT
);
CREATE TABLE Internship (
    Name VARCHAR(50),
    DOB DATE,
    DateOfJoining DATE,
    Gender CHAR(1),
    Salary INT
);
INSERT INTO Students VALUES
('Abhishek', 'JNU', 'BTECH', 34000),
('Nayan', 'DU', 'BBA', 26000),
('Yashasvi', 'BHU', 'BTECH', 42000),
('Anurag', 'JMI', 'MTECH', 54000),
('Smriti', 'AMU', 'MTECH', 52000),
('Sonia', 'AU', 'BCA', 41000),
('Rahul', 'DU', 'BSC', 33000),
('Amit', 'JMI', 'BED', 37000),
('Hari', 'JNU', 'MBA', 46000),
('Ravi', 'AMU', 'MCA', 48000),
('Pranay', 'AMU', 'MA', 39000),
('John', 'BHU', 'BA', 31000),
('Naveen', 'JMI', 'MSC', 43000),
('Sreya', 'JNU', 'MCA', 47000),
('Sowmya', 'DIJ', 'MBA', 49000);
SELECT * FROM Students;
SELECT * FROM Books;
SELECT * FROM Internship;
SELECT TOP 1 Branch, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Branch
ORDER BY TotalStudents DESC;
SELECT CollegeName, Branch, College_Fees
FROM Students
WHERE College_Fees < (SELECT AVG(College_Fees) FROM Students);
SELECT BookPublished, Units
FROM Books
WHERE Units < (SELECT AVG(Units) FROM Books);
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'F'
ORDER BY DOB ASC;
SELECT TOP 1 MONTH(DateOfJoining) AS Month, COUNT(*) AS TotalStudents
FROM Internship
GROUP BY MONTH(DateOfJoining)
ORDER BY TotalStudents DESC;
SELECT Name, DATEDIFF(YEAR, DOB, GETDATE()) AS Age
FROM Internship;
SELECT Branch, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Branch;
SELECT TOP 1 BookPublished, Discount
FROM Books
ORDER BY Discount DESC;
SELECT Name, DateOfJoining
FROM Internship
ORDER BY DateOfJoining ASC;
SELECT BookPublished, Price, 
       Price * Discount AS DiscountAmount,
       Price - (Price * Discount) AS DiscountedPrice
FROM Books;
SELECT TOP 1 BookPublished, Price
FROM Books
ORDER BY Price DESC;
SELECT TOP 1 CollegeName, Branch, College_Fees
FROM Students
ORDER BY College_Fees DESC;
SELECT TOP 1 BookPublished, Price
FROM Books
ORDER BY Price DESC;
SELECT TOP 1 Name, BookPublished, Units
FROM Books
ORDER BY Units ASC;
SELECT TOP 1 Name, BookPublished, Price
FROM Books
ORDER BY Price DESC;
SELECT TOP 1 Name, BookPublished, Price
FROM Books
ORDER BY Price ASC;
SELECT BookPublished, Price
FROM Books
WHERE Price = (SELECT MAX(Price) FROM Books)
OR Price = (SELECT MIN(Price) FROM Books);
SELECT TOP 1 Name, DOB
FROM Internship
ORDER BY DOB DESC;
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'M'
ORDER BY DOB ASC;
SELECT Name, Salary
FROM Internship
WHERE Gender = 'M' 
AND Salary < (SELECT AVG(Salary) FROM Internship WHERE Gender = 'F');
SELECT TOP 1 Name, Salary
FROM Internship
WHERE Gender = 'M'
ORDER BY Salary DESC;
SELECT Name, Branch
FROM Students
WHERE Branch IN ('MTECH', 'MCA');
SELECT Name, DOB
FROM Internship
WHERE MONTH(DOB) IN (1, 4);
SELECT Name, DOB, DATEDIFF(YEAR, DOB, GETDATE()) AS Age
FROM Internship
ORDER BY Age DESC;
SELECT TOP 1 Name, Salary
FROM Internship
WHERE Salary < (SELECT MAX(Salary) FROM Internship)
ORDER BY Salary DESC;
SELECT TOP 1 CollegeName, COUNT(*) AS TotalStudents
FROM Students
GROUP BY CollegeName
ORDER BY TotalStudents DESC;
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'M'
ORDER BY DOB DESC;
SELECT AVG(Salary) AS AverageSalary
FROM Internship;
SELECT TOP 1 Name, DOB
FROM Internship
ORDER BY DOB ASC;
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'F' AND YEAR(DOB) = 1998
ORDER BY DOB ASC;
SELECT TOP 1 Name, Salary
FROM Internship
WHERE Gender = 'F'
ORDER BY Salary DESC;
SELECT Name, Branch
FROM Students
WHERE Branch = 'MBA';
SELECT TOP 1 CollegeName, COUNT(*) AS TotalStudents
FROM Students
GROUP BY CollegeName
ORDER BY TotalStudents DESC;
SELECT TOP 1 MONTH(DOB) AS Month, COUNT(*) AS TotalStudents
FROM Internship
GROUP BY MONTH(DOB)
ORDER BY TotalStudents DESC;
SELECT TOP 1 BookPublished, Price
FROM Books
ORDER BY Price ASC;
SELECT TOP 1 BookPublished, Units
FROM Books
ORDER BY Units DESC;
SELECT Name, BookPublished, Price
FROM Books
WHERE Price = (SELECT MAX(Price) FROM Books)
OR Price = (SELECT MIN(Price) FROM Books);
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'F'
ORDER BY DOB DESC;
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'M' AND YEAR(DOB) = 1999
ORDER BY DOB ASC;
SELECT CollegeName, COUNT(*) AS TotalStudents
FROM Students
GROUP BY CollegeName;
SELECT BookPublished, Price,
       Price - (Price * Discount) AS SellingCost
FROM Books;
SELECT TOP 1 Name, Salary
FROM Internship
WHERE Gender = 'M'
ORDER BY Salary ASC;
SELECT AVG(Price - (Price * Discount)) AS AvgSellingPrice
FROM Books;
SELECT TOP 1 Name, DOB
FROM Internship
WHERE Gender = 'F' AND YEAR(DOB) = 1999
ORDER BY DOB ASC;
SELECT TOP 1 Name, Salary
FROM Internship
WHERE Gender = 'F'
ORDER BY Salary ASC;
SELECT SUM(Price * Discount) AS TotalDiscount
FROM Books;
SELECT Name, Salary
FROM Internship
ORDER BY Salary ASC;
SELECT COUNT(*) AS TotalMaleStudents
FROM Internship
WHERE Gender = 'M';
SELECT COUNT(*) AS TotalFemaleStudents
FROM Internship
WHERE Gender = 'F';
