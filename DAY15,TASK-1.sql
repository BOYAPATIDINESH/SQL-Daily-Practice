USE Library_Practice;

-- DROP TABLE IF IT EXISTS
DROP TABLE IF EXISTS LibraryBooks;

-- CREATE LIBRARY TABLE (UNIQUE, CHECK, DEFAULT, NOT NULL)
CREATE TABLE LibraryBooks (
    BookID INT PRIMARY KEY,

    -- 1. NOT NULL: Book title cannot be left empty
    Title VARCHAR(100) NOT NULL,

    -- 2. UNIQUE + NOT NULL: Every book must have a distinct ISBN code
    ISBN VARCHAR(20) NOT NULL UNIQUE,

    -- 3. CHECK: Book price must be greater than 0
    Price DECIMAL(8, 2) CHECK (Price > 0),

    -- 4. CHECK: Available copies cannot be negative (0 or more allowed)
    CopiesAvailable INT CHECK (CopiesAvailable >= 0),

    -- 5. DEFAULT: Automatically sets Language to 'English' if skipped
    BookLanguage VARCHAR(30) DEFAULT 'English',

    -- 6. DEFAULT: Automatically sets Status to 'Available' if skipped
    BookStatus VARCHAR(20) NOT NULL DEFAULT 'Available'
);

-- INSERT VALID TEST DATA (6 Books)

-- Rows 1 to 3: Provide all columns explicitly
INSERT INTO LibraryBooks (BookID, Title, ISBN, Price, CopiesAvailable, BookLanguage, BookStatus) VALUES
(1, 'Database System Concepts', 'ISBN-978007', 650.00, 5, 'English', 'Available'),
(2, 'Wings of Fire', 'ISBN-978817', 350.00, 3, 'Telugu', 'Available'),
(3, 'Clean Code', 'ISBN-978013', 899.00, 0, 'English', 'Out of Stock');

-- Rows 4 to 6: Skip 'BookLanguage' and 'BookStatus' to test DEFAULT values
INSERT INTO LibraryBooks (BookID, Title, ISBN, Price, CopiesAvailable) VALUES
(4, 'SQL in 10 Minutes', 'ISBN-978067', 420.00, 8),
(5, 'The Alchemist', 'ISBN-978006', 299.00, 4),
(6, 'Let Us C', 'ISBN-978818', 380.00, 6);

-- DISPLAY THE FINAL LIBRARY TABLE
SELECT * FROM LibraryBooks;