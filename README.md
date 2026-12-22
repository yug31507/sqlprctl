#SQL PRACTICAL TEST
# Smart Library Management System (SQL Project)

A relational database project designed for a librarian to manage books, authors, members, and borrowing transactions. It covers CRUD operations, filtering, sorting, aggregation, joins, subqueries, date/string functions, window functions, and CASE expressions.

---

## Database Schema

### 1. Authors
* `author_id` (INT, Primary Key)
* `name` (VARCHAR)
* `email` (VARCHAR)

### 2. Books
* `book_id` (INT, Primary Key)
* `title` (VARCHAR)
* `author_id` (INT, Foreign Key → `Authors.author_id`)
* `category` (VARCHAR)
* `isbn` (VARCHAR, Unique)
* `published_date` (DATE)
* `price` (DECIMAL)
* `available_copies` (INT)

### 3. Members
* `member_id` (INT, Primary Key)
* `name` (VARCHAR)
* `email` (VARCHAR)
* `phone_number` (VARCHAR)
* `membership_date` (DATE)

### 4. Transactions
* `transaction_id` (INT, Primary Key)
* `member_id` (INT, Foreign Key → `Members.member_id`)
* `book_id` (INT, Foreign Key → `Books.book_id`)
* `borrow_date` (DATE)
* `return_date` (DATE)
* `fine_amount` (DECIMAL)

---

## Features & SQL Concepts Covered

1. **CRUD Operations** – Insert, update availability, delete inactive members, and retrieve available books.
2. **SQL Clauses** – `WHERE`, `HAVING`, and `LIMIT`.
3. **SQL Operators** – `AND`, `OR`, and `NOT`.
4. **Sorting & Grouping** – `ORDER BY` and `GROUP BY`.
5. **Aggregate Functions** – `SUM`, `AVG`, `MAX`, `MIN`, and `COUNT`.
6. **Key Relationships** – Primary Keys and Foreign Keys connecting all four tables.
7. **Joins** – `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN` (emulated using `UNION` in MySQL).
8. **Subqueries** – Nested queries to analyze borrowing history and inactive members.
9. **Date & Time Functions** – `YEAR()`, `DATEDIFF()`, and `DATE_FORMAT()` for publication counts and late fine calculations.
10. **String Functions** – `UPPER()`, `TRIM()`, and `COALESCE()` for data cleaning.
11. **Window Functions** – `RANK()`, cumulative `COUNT()`, and 3-month moving averages.
12. **CASE Expressions** – Dynamic membership status (`Active`/`Inactive`) and book categorization (`New Arrival`, `Classic`, `Regular`).

---
