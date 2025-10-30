-- Library Management System - Assignment 2
-- EASY LEVEL QUERIES (20 Questions)
-- Author: Priyanka A

USE library_mgmt_system;

-- 1. List all book titles and their corresponding categories
SELECT b.title, c.name AS category
FROM BOOK b
JOIN CATEGORY c ON b.category_id = c.category_id;

-- 2. Display all authors who have written more than one book
SELECT a.name AS author_name, COUNT(b.book_id) AS book_count
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
GROUP BY a.author_id, a.name
HAVING COUNT(b.book_id) > 1;

-- 3. Show all publishers located in "Chennai"
SELECT p.name AS publisher_name
FROM PUBLISHER p
JOIN ADDRESS a ON p.address_id = a.address_id
WHERE a.city = 'Chennai';

-- 4. List all students who have borrowed any book
SELECT DISTINCT s.student_id, s.name
FROM STUDENT s
JOIN BORROW br ON s.student_id = br.student_id;

-- 5. Display all books published after the year 2020
SELECT title, publication_year
FROM BOOK
WHERE publication_year > 2020;

-- 6. List all unique book categories available in the library
SELECT DISTINCT name AS category_name
FROM CATEGORY
ORDER BY name;

-- 7. Show all books that have more than 300 pages
SELECT title, pages
FROM BOOK
WHERE pages > 300
ORDER BY pages DESC;

-- 8. Display all faculty members who have borrowed books
SELECT DISTINCT f.faculty_id, f.name, f.department
FROM FACULTY f
JOIN BORROW br ON f.faculty_id = br.faculty_id;

-- 9. List all books whose titles start with "Data"
SELECT book_id, title, publication_year
FROM BOOK
WHERE title LIKE 'Data%';

-- 10. Show all authors from "India"
SELECT DISTINCT a.name AS author_name
FROM AUTHOR a
JOIN BOOK b ON a.author_id = b.author_id
JOIN PUBLISHER p ON b.publisher_id = p.publisher_id
JOIN ADDRESS ad ON p.address_id = ad.address_id
WHERE ad.country = 'India';

-- 11. List all publishers and the number of books they have published
SELECT p.name AS publisher_name, COUNT(b.book_id) AS total_books
FROM PUBLISHER p
LEFT JOIN BOOK b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.name
ORDER BY total_books DESC;

-- 12. Display all students who have not borrowed any books yet
SELECT s.student_id, s.name
FROM STUDENT s
LEFT JOIN BORROW br ON s.student_id = br.student_id
WHERE br.borrow_id IS NULL;

-- 13. Show all books available under the "Computer Science" category
SELECT b.title, b.isbn, b.publication_year
FROM BOOK b
JOIN CATEGORY c ON b.category_id = c.category_id
WHERE c.name = 'Computer Science';

-- 14. List the first 5 books added to the library (based on book_id)
SELECT book_id, title, isbn
FROM BOOK
ORDER BY book_id ASC
LIMIT 5;

-- 15. Show all authors and the books they have written
SELECT a.name AS author_name, b.title AS book_title
FROM AUTHOR a
LEFT JOIN BOOK b ON a.author_id = b.author_id
ORDER BY a.name, b.title;

-- 16. Display all students along with their corresponding addresses
SELECT s.student_id, s.name, a.street, a.city, a.state, a.pincode
FROM STUDENT s
LEFT JOIN ADDRESS a ON s.address_id = a.address_id;

-- 17. List all categories in alphabetical order
SELECT category_id, name
FROM CATEGORY
ORDER BY name ASC;

-- 18. Show all books arranged by published year (newest first)
SELECT title, publication_year, isbn
FROM BOOK
ORDER BY publication_year DESC, title ASC;

-- 19. Display books whose title contains the word "Python"
SELECT title, publication_year
FROM BOOK
WHERE title LIKE '%Python%';

-- 20. Show all students with admission years after 2021
SELECT student_id, name, email, admission_year
FROM STUDENT
WHERE admission_year > 2021
ORDER BY admission_year, name;
