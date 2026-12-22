
-- 1. Create Authors Table
CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

-- 2. Create Books Table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    category VARCHAR(50),
    isbn VARCHAR(20) UNIQUE,
    published_date DATE,
    price DECIMAL(10, 2),
    available_copies INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 3. Create Members Table
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE
);

-- 4. Create Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE
);

-- Insert 10 Rows into Authors
INSERT INTO Authors (author_id, name, email) VALUES
(1, '  Robert C. Martin  ', 'robert.martin@example.com'),
(2, 'Stephen Hawking', 'stephen.h@example.com'),
(3, 'J.K. Rowling', NULL),
(4, 'George Orwell', 'g.orwell@example.com'),
(5, '  Isaac Asimov ', 'isaac.a@example.com'),
(6, 'Yuval Noah Harari', 'yuval.h@example.com'),
(7, 'James Clear', NULL),
(8, 'Carl Sagan', 'carl.sagan@example.com'),
(9, 'F. Scott Fitzgerald', 'fitzgerald@example.com'),
(10, 'Martin Kleppmann', 'martin.k@example.com');

-- Insert 10 Rows into Books
INSERT INTO Books (book_id, title, author_id, category, isbn, published_date, price, available_copies) VALUES
(101, 'Clean Code', 1, 'Technology', '978-0132350884', '2008-08-01', 650.00, 4),
(102, 'A Brief History of Time', 2, 'Science', '978-0553380163', '1998-09-01', 450.00, 3),
(103, 'Harry Potter and the Sorcerer''s Stone', 3, 'Fiction', '978-0590353427', '1997-06-26', 550.00, 0),
(104, '1984', 4, 'Fiction', '978-0451524935', '1949-06-08', 299.00, 5),
(105, 'Foundation', 5, 'Science', '978-0553293357', '1951-06-01', 399.00, 2),
(106, 'Sapiens: A Brief History of Humankind', 6, 'History', '978-0062316097', '2015-02-10', 700.00, 6),
(107, 'Atomic Habits', 7, 'Self-Help', '978-0735211292', '2018-10-16', 520.00, 0),
(108, 'Cosmos', 8, 'Science', '978-0345539434', '2013-12-10', 480.00, 4),
(109, 'The Great Gatsby', 9, 'Fiction', '978-0743273565', '1925-04-10', 250.00, 7),
(110, 'Designing Data-Intensive Applications', 10, 'Technology', '978-1449373320', '2021-03-16', 1200.00, 2);

-- Insert 10 Rows into Members
INSERT INTO Members (member_id, name, email, phone_number, membership_date) VALUES
(1, 'Aarav Sharma', 'aarav.sharma@example.com', '9876543210', '2020-01-15'),
(2, 'Priya Patel', 'priya.patel@example.com', '9876543211', '2021-06-20'),
(3, 'Rohan Verma', NULL, '9876543212', '2022-03-10'),
(4, 'Sneha Gupta', 'sneha.g@example.com', '9876543213', '2023-01-05'),
(5, 'Vikram Singh', 'vikram.s@example.com', '9876543214', '2023-07-18'),
(6, 'Ananya Iyer', 'ananya.i@example.com', '9876543215', '2024-02-12'),
(7, 'Karan Mehta', NULL, '9876543216', '2021-11-30'),
(8, 'Neha Joshi', 'neha.joshi@example.com', '9876543217', '2024-08-25'),
(9, 'Arjun Reddy', 'arjun.r@example.com', '9876543218', '2019-09-14'),
(10, 'Meera Nair', 'meera.n@example.com', '9876543219', '2025-01-10');

-- Insert 10 Rows into Transactions
INSERT INTO Transactions (transaction_id, member_id, book_id, borrow_date, return_date, fine_amount) VALUES
(1, 1, 101, '2026-07-10', '2026-07-24', 0.00),
(2, 1, 102, '2026-08-01', '2026-08-20', 50.00),
(3, 1, 106, '2026-09-05', '2026-09-19', 0.00),
(4, 1, 107, '2026-10-01', NULL, 0.00),
(5, 2, 103, '2026-01-15', '2026-02-05', 70.00),
(6, 4, 102, '2026-11-01', '2026-11-15', 0.00),
(7, 5, 108, '2026-11-10', '2026-12-01', 60.00),
(8, 6, 110, '2026-12-01', NULL, 0.00),
(9, 2, 101, '2024-05-10', '2024-05-24', 0.00),
(10, 4, 105, '2026-10-15', '2026-11-05', 30.00);

SELECT * FROM books;
SELECT * FROM authors;
SELECT * FROM members;
SELECT * FROM transactions;

-- 1.


INSERT INTO Authors (author_id, name, email) VALUES (11, 'Frank Herbert', 'frank.h@example.com');
INSERT INTO Books (book_id, title, author_id, category, isbn, published_date, price, available_copies) 
VALUES (111, 'Dune', 11, 'Science', '978-0441172719', '1965-08-01', 490.00, 5);
INSERT INTO Members (member_id, name, email, phone_number, membership_date) 
VALUES (11, 'Kiran Desai', 'kiran.d@example.com', '9876543220', '2026-12-22');



UPDATE Books 
SET available_copies = available_copies - 1 
WHERE book_id = 101 AND available_copies > 0;


UPDATE Books 
SET available_copies = available_copies + 1 
WHERE book_id = 101;


DELETE FROM members
WHERE member_id IN(SELECT DISTINCT member_id FROM transactions WHERE TIMESTAMPDIFF(year,borrow_date,curdate())>=1);


SELECT * FROM Books 
WHERE available_copies > 0;



-- 2. Use SQL Clauses 



SELECT * FROM Books 
WHERE YEAR(published_date) > 2015;


SELECT * FROM Books 
ORDER BY price DESC 
LIMIT 5;


SELECT * FROM Members 
WHERE YEAR(membership_date) < 2022;



-- 3. Apply SQL Operators


SELECT * FROM Books 
WHERE category = 'Science' AND price < 500;

SELECT * FROM Books 
WHERE NOT available_copies > 0;

SELECT m.member_id, m.name, m.membership_date
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING YEAR(m.membership_date) > 2020 OR COUNT(t.transaction_id) > 3;


-- 4. Sorting & Grouping Data 

SELECT * FROM Books 
ORDER BY title ASC;

SELECT m.member_id, m.name, COUNT(t.transaction_id) AS books_borrowed
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- 5. Use Aggregate Functions 

SELECT category, COUNT(book_id) AS total_books
FROM Books
GROUP BY category;

SELECT ROUND(AVG(price), 2) AS average_book_price 
FROM Books;

SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

SELECT SUM(fine_amount) AS total_fines_collected 
FROM Transactions;

-- 6. Establish Primary & Foreign Key Relationships

-- primary and foreign directly link in create table

-- 7. Implement Joins

SELECT b.book_id, b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id;

SELECT DISTINCT m.member_id, m.name, m.email, t.borrow_date
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
WHERE t.transaction_id IS NOT NULL;

SELECT b.book_id, b.title
FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;

SELECT m.member_id, m.name
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
WHERE t.transaction_id IS NULL
UNION
SELECT m.member_id, m.name
FROM Members m
RIGHT JOIN Transactions t ON m.member_id = t.member_id
WHERE m.member_id IS NULL;

-- 8. Use Subqueries

SELECT DISTINCT title 
FROM Books 
WHERE book_id IN (
    SELECT book_id 
    FROM Transactions 
    WHERE member_id IN (
        SELECT member_id 
        FROM Members 
        WHERE YEAR(membership_date) > 2022
    )
);

SELECT book_id, title 
FROM Books 
WHERE book_id = (
    SELECT book_id 
    FROM Transactions 
    GROUP BY book_id 
    ORDER BY COUNT(*) DESC 
    LIMIT 1
);

SELECT member_id, name 
FROM Members 
WHERE member_id NOT IN (
    SELECT DISTINCT member_id 
    FROM Transactions
);

-- 9. Implement Date & Time Functions

SELECT YEAR(published_date) AS pub_year, COUNT(*) AS book_count
FROM Books
GROUP BY YEAR(published_date)
ORDER BY pub_year DESC;

SELECT transaction_id,
       DATEDIFF(return_date, borrow_date) AS total_days,
       (DATEDIFF(return_date, borrow_date) - 14) * 5 AS late_fine
FROM Transactions
WHERE DATEDIFF(return_date, borrow_date) > 14;

SELECT transaction_id, DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date
FROM Transactions;

-- 10. Use String Manipulation Functions

SELECT UPPER(title) AS uppercase_title 
FROM Books;

SELECT author_id, TRIM(name) AS cleaned_author_name 
FROM Authors;

SELECT name, COALESCE(email, 'Not Provided') AS email_address 
FROM Authors;

SELECT name, COALESCE(email, 'Not Provided') AS email_address 
FROM Members;

-- 11. Implement Window Functions

SELECT 
    b.book_id, 
    b.title, 
    COUNT(t.transaction_id) AS borrow_count,
    RANK() OVER (ORDER BY COUNT(t.transaction_id) DESC) AS popularity_rank
FROM Books b
LEFT JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title;

SELECT 
    member_id, 
    borrow_date, 
    COUNT(transaction_id) OVER (PARTITION BY member_id ORDER BY borrow_date) AS cumulative_borrowed
FROM Transactions;

WITH MonthlyBorrows AS (
    SELECT 
        DATE_FORMAT(borrow_date, '%Y-%m') AS borrow_month,
        COUNT(transaction_id) AS monthly_count
    FROM Transactions
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m')
)
SELECT 
    borrow_month,
    monthly_count,
    ROUND(AVG(monthly_count) OVER (ORDER BY borrow_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3_months
FROM MonthlyBorrows;

-- 12. Apply SQL CASE Expressions

SELECT 
    m.member_id, 
    m.name,
    CASE 
        WHEN MAX(t.borrow_date) >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) THEN 'Active'
        ELSE 'Inactive'
    END AS Membership_Status
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

SELECT 
    book_id, 
    title, 
    published_date,
    CASE 
        WHEN YEAR(published_date) > 2020 THEN 'New Arrival'
        WHEN YEAR(published_date) < 2000 THEN 'Classic'
        ELSE 'Regular'
    END AS book_category
FROM Books;














































