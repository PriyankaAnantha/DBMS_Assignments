-- Library Management System - Assignment 2
-- MEDIUM LEVEL QUERIES (20 Questions)
-- Author: Priyanka A

USE library_mgmt_system;

-- 1. Find the total number of books in each category
SELECT c.name AS category_name, COUNT(b.book_id) AS total_books
FROM CATEGORY c
LEFT JOIN BOOK b ON c.category_id = b.category_id
GROUP BY c.category_id, c.name
ORDER BY total_books DESC;

-- 2. Display the number of books published by each publisher
SELECT p.name AS publisher_name, COUNT(b.book_id) AS books_published
FROM PUBLISHER p
JOIN BOOK b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.name
ORDER BY books_published DESC;

-- 3. Show all students and the total number of books they have borrowed
SELECT s.student_id, s.name, COUNT(br.borrow_id) AS books_borrowed
FROM STUDENT s
LEFT JOIN BORROW br ON s.student_id = br.student_id
GROUP BY s.student_id, s.name
ORDER BY books_borrowed DESC;

-- 4. List all authors and the total number of categories they have written for
SELECT a.name AS author_name, COUNT(DISTINCT b.category_id) AS categories_count
FROM AUTHOR a
LEFT JOIN BOOK b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
ORDER BY categories_count DESC;

-- 5. Find publishers who have published more than 3 books
SELECT p.name AS publisher_name, COUNT(b.book_id) AS book_count
FROM PUBLISHER p
JOIN BOOK b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.name
HAVING COUNT(b.book_id) > 3;

-- 6. Display category names with an average number of pages for each
SELECT c.name AS category_name, AVG(b.pages) AS average_pages
FROM CATEGORY c
JOIN BOOK b ON c.category_id = b.category_id
WHERE b.pages IS NOT NULL
GROUP BY c.category_id, c.name
ORDER BY average_pages DESC;

-- 7. Show all students who have borrowed books in the current month
SELECT DISTINCT s.student_id, s.name
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
WHERE MONTH(br.borrow_date) = MONTH(CURDATE())
  AND YEAR(br.borrow_date) = YEAR(CURDATE());

-- 8. List the top 3 most borrowed books
SELECT b.title, COUNT(br.borrow_id) AS borrow_count
FROM BOOK b
JOIN BORROW br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 3;

-- 9. Find all books that have never been borrowed
SELECT b.book_id, b.title, b.isbn
FROM BOOK b
LEFT JOIN BORROW br ON b.book_id = br.book_id
WHERE br.borrow_id IS NULL;

-- 10. Display the number of books borrowed by faculty and students separately
SELECT 
    'Students' AS member_type,
    COUNT(borrow_id) AS total_borrowed
FROM BORROW
WHERE student_id IS NOT NULL
UNION ALL
SELECT 
    'Faculty' AS member_type,
    COUNT(borrow_id) AS total_borrowed
FROM BORROW
WHERE faculty_id IS NOT NULL;

-- 11. Show the most recently borrowed book details
SELECT b.title, b.isbn, br.borrow_date, br.due_date, br.return_date,
       COALESCE(s.name, f.name) AS borrower_name,
       CASE WHEN s.student_id IS NOT NULL THEN 'Student' ELSE 'Faculty' END AS borrower_type
FROM BORROW br
JOIN BOOK b ON br.book_id = b.book_id
LEFT JOIN STUDENT s ON br.student_id = s.student_id
LEFT JOIN FACULTY f ON br.faculty_id = f.faculty_id
ORDER BY br.borrow_date DESC
LIMIT 1;

-- 12. Display students who have borrowed books written by "James Gosling"
SELECT DISTINCT s.student_id, s.name
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
JOIN BOOK b ON br.book_id = b.book_id
JOIN AUTHOR a ON b.author_id = a.author_id
WHERE a.name = 'James Gosling';

-- 13. Show all books borrowed between two specific dates
SELECT b.title, br.borrow_date, 
       COALESCE(s.name, f.name) AS borrower_name
FROM BOOK b
JOIN BORROW br ON b.book_id = br.book_id
LEFT JOIN STUDENT s ON br.student_id = s.student_id
LEFT JOIN FACULTY f ON br.faculty_id = f.faculty_id
WHERE br.borrow_date BETWEEN '2025-09-10' AND '2025-10-15'
ORDER BY br.borrow_date;

-- 14. Find the author who has the maximum number of books published
SELECT a.name AS author_name, COUNT(b.book_id) AS book_count
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
ORDER BY book_count DESC
LIMIT 1;

-- 15. List each category and the number of distinct authors under it
SELECT c.name AS category_name, COUNT(DISTINCT b.author_id) AS author_count
FROM CATEGORY c
LEFT JOIN BOOK b ON c.category_id = b.category_id
GROUP BY c.category_id, c.name
ORDER BY author_count DESC;

-- 16. Find publishers that published books before 2015
SELECT DISTINCT p.name AS publisher_name
FROM PUBLISHER p
JOIN BOOK b ON p.publisher_id = b.publisher_id
WHERE b.publication_year < 2015
ORDER BY p.name;

-- 17. Display each book and the name of the student who last borrowed it
SELECT b.title, s.name AS last_borrower, br.borrow_date
FROM BOOK b
JOIN BORROW br ON b.book_id = br.book_id
LEFT JOIN STUDENT s ON br.student_id = s.student_id
WHERE br.borrow_date = (
    SELECT MAX(br2.borrow_date)
    FROM BORROW br2
    WHERE br2.book_id = b.book_id
)
ORDER BY br.borrow_date DESC;

-- 18. Show total fines collected per month (if fine table exists)
-- Note: Since fine table doesn't exist, this query calculates potential fines
-- based on overdue books (assuming $1 per day overdue)
SELECT 
    YEAR(br.borrow_date) AS year,
    MONTH(br.borrow_date) AS month,
    COUNT(*) AS overdue_books,
    SUM(DATEDIFF(COALESCE(br.return_date, CURDATE()), br.due_date)) AS total_overdue_days,
    SUM(DATEDIFF(COALESCE(br.return_date, CURDATE()), br.due_date)) AS potential_fines
FROM BORROW br
WHERE COALESCE(br.return_date, CURDATE()) > br.due_date
GROUP BY YEAR(br.borrow_date), MONTH(br.borrow_date)
ORDER BY year DESC, month DESC;

-- 19. List each author along with their oldest published book
SELECT a.name AS author_name, b.title, b.publication_year
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
WHERE b.publication_year = (
    SELECT MIN(b2.publication_year)
    FROM BOOK b2
    WHERE b2.author_id = a.author_id
)
ORDER BY b.publication_year;

-- 20. Find students whose borrow count is above the average borrow count of all students
SELECT s.student_id, s.name, COUNT(br.borrow_id) AS borrow_count
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(br.borrow_id) > (
    SELECT AVG(borrow_count)
    FROM (
        SELECT COUNT(br2.borrow_id) AS borrow_count
        FROM BORROW br2
        WHERE br2.student_id IS NOT NULL
        GROUP BY br2.student_id
    ) AS avg_table
)
ORDER BY borrow_count DESC;
