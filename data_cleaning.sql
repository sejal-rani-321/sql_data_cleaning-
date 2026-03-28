CREATE TABLE Books (
    ISBN VARCHAR(20) PRIMARY KEY,
    Book_Title VARCHAR(255),
    Book_Author VARCHAR(255),
    Year_Of_Publication INT,
    Publisher VARCHAR(255),
    Image_URL_S TEXT,
    Image_URL_M TEXT,
    Image_URL_L TEXT
);

CREATE TABLE Rating (
    User_ID VARCHAR(10),
    ISBN VARCHAR(20),
    Book_Rating INT,
    
    PRIMARY KEY (User_ID, ISBN),
    
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID),
    FOREIGN KEY (ISBN) REFERENCES Books(ISBN)
);
CREATE TABLE Users ( User_ID VARCHAR(10) PRIMARY KEY, Location VARCHAR(100), Age INT );



--  BOOKS TABLE CLEANING

-- Backup
CREATE TABLE books_backup AS SELECT * FROM books;

-- Remove duplicates
DELETE FROM books
WHERE ISBN NOT IN (
    SELECT MIN(ISBN)
    FROM books
    GROUP BY ISBN
);

-- Handle NULL values
UPDATE books
SET Book_Author = 'Unknown'
WHERE Book_Author IS NULL;

UPDATE books
SET Publisher = 'Unknown'
WHERE Publisher IS NULL;

-- Fix invalid Year
UPDATE books
SET Year_Of_Publication = NULL
WHERE Year_Of_Publication < 1900 OR Year_Of_Publication > 2025;

-- Trim spaces
UPDATE books
SET Book_Title = TRIM(Book_Title),
    Book_Author = TRIM(Book_Author);



--  USERS TABLE CLEANING

-- Backup
CREATE TABLE users_backup AS SELECT * FROM users;

-- Remove duplicates
DELETE FROM users
WHERE User_ID NOT IN (
    SELECT MIN(User_ID)
    FROM users
    GROUP BY User_ID
);

-- Fix invalid Age
UPDATE users
SET Age = NULL
WHERE Age < 5 OR Age > 100;

-- Fill missing Age with average
UPDATE users
SET Age = (SELECT AVG(Age) FROM users)
WHERE Age IS NULL;

-- Trim Location
UPDATE users
SET Location = TRIM(Location);



--  RATINGS TABLE CLEANING

-- Backup
CREATE TABLE ratings_backup AS SELECT * FROM ratings;

-- Remove duplicates
DELETE FROM ratings
WHERE (User_ID, ISBN) NOT IN (
    SELECT User_ID, ISBN
    FROM ratings
    GROUP BY User_ID, ISBN
);

-- Remove invalid ratings
DELETE FROM ratings
WHERE Book_Rating < 0 OR Book_Rating > 10;

-- Remove NULL values
DELETE FROM ratings
WHERE User_ID IS NULL OR ISBN IS NULL;



-- FINAL VALIDATION (JOIN)

SELECT *
FROM ratings r
JOIN books b ON r.ISBN = b.ISBN
JOIN users u ON r.User_ID = u.User_ID;-- 
-- 📚 BOOKS TABLE CLEANING

-- Backup
CREATE TABLE books_backup AS SELECT * FROM books;

-- Remove duplicates
DELETE FROM books
WHERE ISBN NOT IN (
    SELECT MIN(ISBN)
    FROM books
    GROUP BY ISBN
);

-- Handle NULL values
UPDATE books
SET Book_Author = 'Unknown'
WHERE Book_Author IS NULL;

UPDATE books
SET Publisher = 'Unknown'
WHERE Publisher IS NULL;

-- Fix invalid Year
UPDATE books
SET Year_Of_Publication = NULL
WHERE Year_Of_Publication < 1900 OR Year_Of_Publication > 2025;

-- Trim spaces
UPDATE books
SET Book_Title = TRIM(Book_Title),
    Book_Author = TRIM(Book_Author);



--  USERS TABLE CLEANING

-- Backup
CREATE TABLE users_backup AS SELECT * FROM users;

-- Remove duplicates
DELETE FROM users
WHERE User_ID NOT IN (
    SELECT MIN(User_ID)
    FROM users
    GROUP BY User_ID
);

-- Fix invalid Age
UPDATE users
SET Age = NULL
WHERE Age < 5 OR Age > 100;

-- Fill missing Age with average
UPDATE users
SET Age = (SELECT AVG(Age) FROM users)
WHERE Age IS NULL;

-- Trim Location
UPDATE users
SET Location = TRIM(Location);



--  RATINGS TABLE CLEANING

-- Backup
CREATE TABLE ratings_backup AS SELECT * FROM ratings;

-- Remove duplicates
DELETE FROM ratings
WHERE (User_ID, ISBN) NOT IN (
    SELECT User_ID, ISBN
    FROM ratings
    GROUP BY User_ID, ISBN
);

-- Remove invalid ratings
DELETE FROM ratings
WHERE Book_Rating < 0 OR Book_Rating > 10;

-- Remove NULL values
DELETE FROM ratings
WHERE User_ID IS NULL OR ISBN IS NULL;



--FINAL VALIDATION 


SELECT *
FROM ratings r
JOIN books b ON r.ISBN = b.ISBN
JOIN users u ON r.User_ID = u.User_ID;