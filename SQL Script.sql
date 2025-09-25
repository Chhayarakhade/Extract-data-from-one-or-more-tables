CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Authors (AuthorID INT AUTO_INCREMENT PRIMARY KEY, Name VARCHAR(100), Country VARCHAR(50));
INSERT INTO Authors (Name, Country) VALUES ('J.K. Rowling', 'United Kingdom');
INSERT INTO Authors (Name, Country) VALUES ('George Orwell', 'United Kingdom');
INSERT INTO Authors (Name, Country) VALUES ('Haruki Murakami', 'Japan');
INSERT INTO Authors (Name, Country) VALUES ('Gabriel García Márquez', 'Colombia');

CREATE TABLE Books (BookID INT AUTO_INCREMENT PRIMARY KEY, Title VARCHAR(150), Genre VARCHAR(50), PublicationYear INT, 
AuthorID INT, FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID));
INSERT INTO Books (Title, Genre, PublicationYear, AuthorID) VALUES ('1984', 'Dystopian', 1949, 2);
INSERT INTO Books (Title, Genre, PublicationYear, AuthorID) VALUES ('Kafka on the Shore', 'Magical Realism', 2002, 3);
INSERT INTO Books (Title, Genre, PublicationYear, AuthorID) VALUES ('Love in the Time of Cholera', NULL, 1985, 4);
INSERT INTO Books (Title, Genre, PublicationYear, AuthorID) VALUES ('Harry Potter and the Philosopher\'s Stone', 'Fantasy', NULL, 1);

CREATE TABLE Members (MemberID INT AUTO_INCREMENT PRIMARY KEY, Name VARCHAR(100), Email VARCHAR(100) UNIQUE, JoinDate DATE);
INSERT INTO Members (Name, Email, JoinDate) VALUES ('Alice Johnson', 'alice@example.com', '2023-01-15');
INSERT INTO Members (Name, Email, JoinDate) VALUES ('Bob Smith', 'bob@example.com', '2023-02-20');
INSERT INTO Members (Name, Email, JoinDate) VALUES ('Charlie Lee', 'charlie@example.com', '2023-03-05');

CREATE TABLE Loans (LoanID INT AUTO_INCREMENT PRIMARY KEY, BookID INT, MemberID INT, LoanDate DATE, ReturnDate DATE,
FOREIGN KEY (BookID) REFERENCES Books(BookID), FOREIGN KEY (MemberID) REFERENCES Members(MemberID));
INSERT INTO Loans (BookID, MemberID, LoanDate, ReturnDate) VALUES (1, 1, '2023-04-01', '2023-04-15');
INSERT INTO Loans (BookID, MemberID, LoanDate, ReturnDate) VALUES (2, 2, '2023-04-10', NULL);
INSERT INTO Loans (BookID, MemberID, LoanDate, ReturnDate) VALUES (3, 3, '2023-04-12', '2023-04-25');

select*from Books;
select*from Members;
select*from loans;

UPDATE Books SET Genre = 'Romance' WHERE Title = 'Love in the Time of Cholera';

UPDATE Books SET PublicationYear = 1997 WHERE Title = 'Harry Potter and the Philosopher\'s Stone';

UPDATE Members SET Email = 'alice.johnson@example.com' WHERE Name = 'Alice Johnson';

UPDATE Loans SET ReturnDate = '2023-04-20' WHERE LoanID = 2;

DELETE FROM Members WHERE Name = 'Charlie Lee';

DELETE FROM Books WHERE Title = 'Kafka on the Shore';

DELETE FROM Loans WHERE ReturnDate IS NULL;

-- apply where and or like limit between and sort with order by
 -- View All Books with Author Info
SELECT Books.Title, Books.Genre, Books.PublicationYear, Authors.Name AS Author FROM Books JOIN Authors ON Books.AuthorID = Authors.AuthorID ORDER BY Books.PublicationYear DESC;

-- Members Who Joined in February or March 2023
SELECT Name, Email, JoinDate FROM Members WHERE JoinDate BETWEEN '2023-02-01' AND '2023-03-31' ORDER BY JoinDate;

-- Search for Books with Genre Containing 'Fantasy'
SELECT Title, Genre FROM Books WHERE Genre LIKE 'F%' ORDER BY Title;

-- Recently Published Books (After 1990)
SELECT Title, PublicationYear FROM Books WHERE PublicationYear > 1990 ORDER BY PublicationYear DESC;

-- Top 2 Most Recent Members
SELECT Name, Email, JoinDate FROM Members ORDER BY JoinDate DESC LIMIT 2;

-- Loans That Were Returned Late (After 2023-04-15)
SELECT LoanID, BookID, MemberID, LoanDate, ReturnDate FROM Loans WHERE ReturnDate > '2023-04-15' ORDER BY ReturnDate;

-- Books Without a Genre
SELECT Title, PublicationYear FROM Books WHERE Genre IS NULL;