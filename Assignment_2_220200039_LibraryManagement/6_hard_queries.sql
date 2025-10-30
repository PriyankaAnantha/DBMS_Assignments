-- Library Management System - Assignment 2
-- HARD LEVEL QUERIES (15 Challenges) + BONUS QUESTIONS
-- Author: Priyanka A

USE library_mgmt_system;

-- 1. Find the students who have borrowed all books written by a particular author
SELECT s.student_id, s.name
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
JOIN BOOK b ON br.book_id = b.book_id
JOIN AUTHOR a ON b.author_id = a.author_id
WHERE a.name = 'George Orwell'
GROUP BY s.student_id, s.name
HAVING COUNT(DISTINCT b.book_id) = (
    SELECT COUNT(*)
    FROM BOOK b2
    JOIN AUTHOR a2 ON b2.author_id = a2.author_id
    WHERE a2.name = 'George Orwell'
);

-- 2. Display the top 2 most active borrowers (students/faculty) per category
WITH CategoryBorrowCounts AS (
    SELECT 
        c.category_id,
        c.name AS category_name,
        COALESCE(s.student_id, f.faculty_id) AS member_id,
        COALESCE(s.name, f.name) AS member_name,
        CASE WHEN s.student_id IS NOT NULL THEN 'Student' ELSE 'Faculty' END AS member_type,
        COUNT(br.borrow_id) AS borrow_count,
        ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY COUNT(br.borrow_id) DESC) AS rank_num
    FROM BORROW br
    JOIN BOOK bk ON br.book_id = bk.book_id
    JOIN CATEGORY c ON bk.category_id = c.category_id
    LEFT JOIN STUDENT s ON br.student_id = s.student_id
    LEFT JOIN FACULTY f ON br.faculty_id = f.faculty_id
    GROUP BY c.category_id, c.name, member_id, member_name, member_type
)
SELECT category_name, member_name, member_type, borrow_count
FROM CategoryBorrowCounts
WHERE rank_num <= 2
ORDER BY category_name, borrow_count DESC;

-- 3. Find the category with the maximum total borrowed count
SELECT c.name AS category_name, COUNT(br.borrow_id) AS total_borrows
FROM CATEGORY c
JOIN BOOK b ON c.category_id = b.category_id
JOIN BORROW br ON b.book_id = br.book_id
GROUP BY c.category_id, c.name
ORDER BY total_borrows DESC
LIMIT 1;

-- 4. List authors who have books in all categories
SELECT a.name AS author_name
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
HAVING COUNT(DISTINCT b.category_id) = (SELECT COUNT(*) FROM CATEGORY);

-- 5. Find the publisher whose books have been borrowed the most
SELECT p.name AS publisher_name, COUNT(br.borrow_id) AS total_borrows
FROM PUBLISHER p
JOIN BOOK b ON p.publisher_id = b.publisher_id
JOIN BORROW br ON b.book_id = br.book_id
GROUP BY p.publisher_id, p.name
ORDER BY total_borrows DESC
LIMIT 1;

-- 6. Display each student's most recently borrowed book
SELECT s.student_id, s.name, b.title, br.borrow_date
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
JOIN BOOK b ON br.book_id = b.book_id
WHERE br.borrow_date = (
    SELECT MAX(br2.borrow_date)
    FROM BORROW br2
    WHERE br2.student_id = s.student_id
)
ORDER BY s.student_id;

-- 7. List the most popular author in each category (based on borrow frequency)
WITH AuthorBorrowsByCategory AS (
    SELECT 
        c.category_id,
        c.name AS category_name,
        a.author_id,
        a.name AS author_name,
        COUNT(br.borrow_id) AS borrow_count,
        RANK() OVER (PARTITION BY c.category_id ORDER BY COUNT(br.borrow_id) DESC) AS popularity_rank
    FROM BORROW br
    JOIN BOOK b ON br.book_id = b.book_id
    JOIN AUTHOR a ON b.author_id = a.author_id
    JOIN CATEGORY c ON b.category_id = c.category_id
    GROUP BY c.category_id, c.name, a.author_id, a.name
)
SELECT category_name, author_name, borrow_count
FROM AuthorBorrowsByCategory
WHERE popularity_rank = 1
ORDER BY category_name;

-- 8. Show the running total of borrow count by year
SELECT 
    YEAR(borrow_date) AS year,
    COUNT(borrow_id) AS yearly_borrows,
    SUM(COUNT(borrow_id)) OVER (ORDER BY YEAR(borrow_date)) AS running_total
FROM BORROW
GROUP BY YEAR(borrow_date)
ORDER BY year;

-- 9. Rank each book based on total borrow frequency
SELECT 
    b.book_id,
    b.title,
    COUNT(br.borrow_id) AS borrow_count,
    RANK() OVER (ORDER BY COUNT(br.borrow_id) DESC) AS borrow_rank
FROM BOOK b
LEFT JOIN BORROW br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_rank;

-- 10. Find books that were never borrowed in the last 12 months
SELECT b.book_id, b.title
FROM BOOK b
WHERE b.book_id NOT IN (
    SELECT DISTINCT book_id
    FROM BORROW
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
);

-- 11. List students who borrowed books published before their year of admission
SELECT DISTINCT s.student_id, s.name, s.admission_year, 
       b.title, b.publication_year
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
JOIN BOOK b ON br.book_id = b.book_id
WHERE b.publication_year < s.admission_year
ORDER BY s.student_id;

-- 12. Display average borrow duration per category using nested subqueries
SELECT 
    c.name AS category_name,
    (
        SELECT AVG(DATEDIFF(br.return_date, br.borrow_date))
        FROM BORROW br
        JOIN BOOK b ON br.book_id = b.book_id
        WHERE b.category_id = c.category_id
          AND br.return_date IS NOT NULL
    ) AS avg_borrow_days
FROM CATEGORY c
ORDER BY avg_borrow_days DESC;

-- 13. Show rank of publishers based on total number of books published
SELECT 
    p.name AS publisher_name,
    COUNT(b.book_id) AS total_books,
    RANK() OVER (ORDER BY COUNT(b.book_id) DESC) AS publisher_rank
FROM PUBLISHER p
JOIN BOOK b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.name
ORDER BY publisher_rank;

-- 14. Display each author with the difference between their total books and the library average
SELECT 
    a.name AS author_name,
    COUNT(b.book_id) AS book_count,
    COUNT(b.book_id) - (
        SELECT AVG(book_count)
        FROM (
            SELECT COUNT(b2.book_id) AS book_count
            FROM BOOK b2
            GROUP BY b2.author_id
        ) AS avg_calc
    ) AS difference_from_average
FROM AUTHOR a
LEFT JOIN BOOK b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
ORDER BY book_count DESC;

-- 15. Find students who have borrowed more books than their department's average
-- Note: Since students don't have departments in our schema, 
-- we'll compare against the overall student average
SELECT s.student_id, s.name, COUNT(br.borrow_id) AS borrow_count
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(br.borrow_id) > (
    SELECT AVG(student_borrows)
    FROM (
        SELECT COUNT(br2.borrow_id) AS student_borrows
        FROM STUDENT s2
        LEFT JOIN BORROW br2 ON s2.student_id = br2.student_id
        GROUP BY s2.student_id
    ) AS avg_table
)
ORDER BY borrow_count DESC;


-- ========================================
-- DATE FUNCTION EXTENSION (Bonus 5 Questions)
-- ========================================

-- 1. Display students who borrowed books in the current week
SELECT DISTINCT s.student_id, s.name, br.borrow_date
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
WHERE YEARWEEK(br.borrow_date, 1) = YEARWEEK(CURDATE(), 1);

-- 2. Show all books borrowed in the same month as their published month
SELECT b.title, b.publication_year, br.borrow_date
FROM BOOK b
JOIN BORROW br ON b.book_id = br.book_id
WHERE MONTH(br.borrow_date) = MONTH(STR_TO_DATE(CONCAT(b.publication_year, '-01-01'), '%Y-%m-%d'));

-- 3. List authors who have published books in the last 5 years
SELECT DISTINCT a.name AS author_name
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
WHERE b.publication_year >= YEAR(CURDATE()) - 5;

-- 4. Display each faculty's total borrow duration in days
SELECT 
    f.faculty_id,
    f.name,
    SUM(DATEDIFF(COALESCE(br.return_date, CURDATE()), br.borrow_date)) AS total_borrow_days
FROM FACULTY f
JOIN BORROW br ON f.faculty_id = br.faculty_id
GROUP BY f.faculty_id, f.name
ORDER BY total_borrow_days DESC;

-- 5. Find all students who borrowed books on their birthday
-- Note: Since we don't have birthdate in STUDENT table, 
-- this is a placeholder query showing the structure
SELECT s.student_id, s.name, br.borrow_date
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id
-- WHERE MONTH(br.borrow_date) = MONTH(s.birthdate)
--   AND DAY(br.borrow_date) = DAY(s.birthdate)
LIMIT 0;  -- Returns empty since birthdate doesn't exist


-- ========================================
-- WINDOW FUNCTION EXTENSION (Bonus 5 Questions)
-- ========================================

-- 1. Rank books in each category based on the total times borrowed
SELECT 
    c.name AS category_name,
    b.title,
    COUNT(br.borrow_id) AS borrow_count,
    RANK() OVER (PARTITION BY c.category_id ORDER BY COUNT(br.borrow_id) DESC) AS category_rank
FROM BOOK b
JOIN CATEGORY c ON b.category_id = c.category_id
LEFT JOIN BORROW br ON b.book_id = br.book_id
GROUP BY c.category_id, c.name, b.book_id, b.title
ORDER BY c.name, category_rank;

-- 2. Show each student's borrow count and rank within their department
-- Note: Students don't have department, so ranking all students
SELECT 
    s.student_id,
    s.name,
    COUNT(br.borrow_id) AS borrow_count,
    RANK() OVER (ORDER BY COUNT(br.borrow_id) DESC) AS student_rank
FROM STUDENT s
LEFT JOIN BORROW br ON s.student_id = br.student_id
GROUP BY s.student_id, s.name
ORDER BY student_rank;

-- 3. Display moving average of book borrow count per category (last 3 months)
WITH MonthlyBorrows AS (
    SELECT 
        c.category_id,
        c.name AS category_name,
        DATE_FORMAT(br.borrow_date, '%Y-%m') AS month,
        COUNT(br.borrow_id) AS monthly_borrows
    FROM CATEGORY c
    JOIN BOOK b ON c.category_id = b.category_id
    JOIN BORROW br ON b.book_id = br.book_id
    GROUP BY c.category_id, c.name, DATE_FORMAT(br.borrow_date, '%Y-%m')
)
SELECT 
    category_name,
    month,
    monthly_borrows,
    AVG(monthly_borrows) OVER (
        PARTITION BY category_id 
        ORDER BY month 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_3months
FROM MonthlyBorrows
ORDER BY category_name, month;

-- 4. Rank authors globally by total borrow frequency
SELECT 
    a.name AS author_name,
    COUNT(br.borrow_id) AS total_borrows,
    RANK() OVER (ORDER BY COUNT(br.borrow_id) DESC) AS global_rank
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
LEFT JOIN BORROW br ON b.book_id = br.book_id
GROUP BY a.author_id, a.name
ORDER BY global_rank;

-- 5. Show percentile grouping (NTILE 4) of students based on total borrowed books
SELECT 
    s.student_id,
    s.name,
    COUNT(br.borrow_id) AS books_borrowed,
    NTILE(4) OVER (ORDER BY COUNT(br.borrow_id) DESC) AS quartile
FROM STUDENT s
LEFT JOIN BORROW br ON s.student_id = br.student_id
GROUP BY s.student_id, s.name
ORDER BY quartile, books_borrowed DESC;
