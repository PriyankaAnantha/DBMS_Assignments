-- Library Management System - Data Insertion
-- Author: Priyanka A

USE library_mgmt_system;

-- Insert addresses for various entities
INSERT INTO ADDRESS (street, city, state, pincode) VALUES
('45 MG Road', 'Bangalore', 'Karnataka', '560001'),
('78 Anna Salai', 'Chennai', 'Tamil Nadu', '600002'),
('102 Marine Drive', 'Mumbai', 'Maharashtra', '400021'),
('25 Park Street', 'Kolkata', 'West Bengal', '700016'),
('88 Connaught Place', 'New Delhi', 'Delhi', '110001'),
('155 KBR Park Road', 'Hyderabad', 'Telangana', '500034'),
('220 FC Road', 'Pune', 'Maharashtra', '411004'),
('310 CG Road', 'Ahmedabad', 'Gujarat', '380009'),
('412 MI Road', 'Jaipur', 'Rajasthan', '302001'),
('515 Hazratganj', 'Lucknow', 'Uttar Pradesh', '226001'),
('610 Sector 17', 'Chandigarh', 'Chandigarh', '160017'),
('715 GS Road', 'Guwahati', 'Assam', '781005'),
('820 Infocity', 'Bhubaneswar', 'Odisha', '751024'),
('920 VIP Road', 'Kochi', 'Kerala', '682021'),
('125 Brigade Road', 'Bangalore', 'Karnataka', '560025'),
('245 T Nagar', 'Chennai', 'Tamil Nadu', '600017'),
('360 Juhu', 'Mumbai', 'Maharashtra', '400049'),
('475 Salt Lake', 'Kolkata', 'West Bengal', '700091'),
('580 Hauz Khas', 'New Delhi', 'Delhi', '110016'),
('685 Jubilee Hills', 'Hyderabad', 'Telangana', '500033');

-- Insert book categories
INSERT INTO CATEGORY (name, description) VALUES
('Computer Science', 'Books related to programming, algorithms, and data structures.'),
('Physics', 'Books covering classical and modern physics.'),
('Mathematics', 'Books on algebra, calculus, and advanced topics.'),
('Literature', 'Classic novels and literary criticism.'),
('History', 'World history, biographies, and historical events.');

-- Insert authors
INSERT INTO AUTHOR (name) VALUES
('Herbert Schildt'),
('Robert C. Martin'),
('Yuval Noah Harari'),
('George Orwell'),
('Stephen Hawking');

-- Insert publishers with addresses
INSERT INTO PUBLISHER (name, phone, address_id) VALUES
('Penguin Random House', '9876543210', 1),
('HarperCollins', '8765432109', 2),
('Simon & Schuster', '7654321098', 3),
('Hachette Book Group', '6543210987', 4),
('Macmillan Publishers', '9123456780', 5);

-- Insert students with diverse profiles
INSERT INTO STUDENT (student_id, name, email, phone, admission_year, address_id) VALUES
('STU001', 'Rohan Sharma', 'rohan.sharma@gmail.com', '9988776655', 2022, 6),
('STU002', 'Priya Singh', 'priya.singh@yahoo.com', '9876512345', 2021, 7),
('STU003', 'Amit Kumar', 'amit.kumar@gmail.com', '9765432109', 2023, 8),
('STU004', 'Sneha Patel', 'sneha.patel@gmail.com', '9654321098', 2022, 9),
('STU005', 'Vikram Bose', 'vikram.bose@yahoo.co.in', '9543210987', 2021, 10),
('STU006', 'Anjali Mehta', 'anjali.mehta@gmail.com', '9432109876', 2023, 11),
('STU007', 'Karan Nair', 'karan.nair@yahoo.com', '9321098765', 2022, 12),
('STU008', 'Meera Reddy', 'meera.reddy@gmail.co.in', '9210987654', 2021, 13),
('STU009', 'Tarun Gupta', 'tarun.gupta@gmail.com', '9109876543', 2023, 14),
('STU010', 'Deepika Iyer', 'deepika.iyer@yahoo.com', '9098765432', 2022, 15);

-- Insert faculty members
INSERT INTO FACULTY (faculty_id, name, email, phone, department, address_id) VALUES
('FAC001', 'Dr. Ashok Verma', 'ashok.verma@gmail.com', '8989898989', 'Computer Science', 16),
('FAC002', 'Prof. Sunita Rao', 'sunita.rao@yahoo.co.in', '8877665544', 'Physics', 17),
('FAC003', 'Dr. Rajesh Khanna', 'rajesh.khanna@gmail.com', '8765412345', 'Mathematics', 18),
('FAC004', 'Prof. Meenakshi Das', 'meenakshi.das@gmail.com', '8654321098', 'Literature', 19),
('FAC005', 'Dr. Suresh Patil', 'suresh.patil@yahoo.com', '8543210987', 'History', 20);

-- Insert books with comprehensive details
INSERT INTO BOOK (title, isbn, publication_year, pages, publisher_id, category_id, author_id) VALUES
('Java: The Complete Reference', '9780071808552', 2022, 1248, 1, 1, 1),
('Clean Code', '9780132350884', 2008, 464, 2, 1, 2),
('Sapiens: A Brief History of Humankind', '9780062316097', 2015, 443, 3, 5, 3),
('1984', '9780451524935', 1949, 328, 4, 4, 4),
('A Brief History of Time', '9780553380163', 1988, 256, 5, 2, 5),
('C++: The Complete Reference', '9781259589400', 2017, 1056, 1, 1, 1),
('The Clean Coder', '9780137081073', 2011, 256, 2, 1, 2),
('Homo Deus: A Brief History of Tomorrow', '9780062464316', 2017, 450, 3, 5, 3),
('Animal Farm', '9780451526342', 1945, 112, 4, 4, 4),
('The Universe in a Nutshell', '9780553802023', 2001, 224, 5, 2, 5);

-- Insert borrow transactions for students
INSERT INTO BORROW (book_id, student_id, faculty_id, borrow_date, due_date, return_date) VALUES
(1, 'STU001', NULL, '2025-09-05', '2025-09-19', NULL),
(2, 'STU002', NULL, '2025-09-06', '2025-09-20', '2025-09-15'),
(3, 'STU003', NULL, '2025-09-08', '2025-09-22', NULL),
(4, 'STU004', NULL, '2025-09-10', '2025-09-24', '2025-09-18'),
(5, 'STU005', NULL, '2025-09-12', '2025-09-26', NULL),
(6, 'STU006', NULL, '2025-09-14', '2025-09-28', '2025-09-22'),
(7, 'STU007', NULL, '2025-09-15', '2025-09-29', NULL),
(8, 'STU008', NULL, '2025-09-18', '2025-10-02', '2025-09-28'),
(9, 'STU009', NULL, '2025-09-20', '2025-10-04', NULL),
(10, 'STU010', NULL, '2025-09-22', '2025-10-06', NULL);

-- Insert borrow transactions for faculty
INSERT INTO BORROW (book_id, student_id, faculty_id, borrow_date, due_date, return_date) VALUES
(1, NULL, 'FAC001', '2025-09-25', '2025-10-25', NULL),
(2, NULL, 'FAC002', '2025-09-26', '2025-10-26', '2025-10-05'),
(3, NULL, 'FAC003', '2025-09-28', '2025-10-28', NULL),
(4, NULL, 'FAC004', '2025-09-30', '2025-10-30', '2025-10-10'),
(5, NULL, 'FAC005', '2025-10-01', '2025-10-31', NULL);

-- Insert additional student borrows for testing
INSERT INTO BORROW (book_id, student_id, faculty_id, borrow_date, due_date, return_date) VALUES
(6, 'STU001', NULL, '2025-10-05', '2025-10-19', NULL),
(7, 'STU002', NULL, '2025-10-08', '2025-10-22', NULL),
(8, 'STU003', NULL, '2025-10-10', '2025-10-24', '2025-10-18'),
(9, 'STU004', NULL, '2025-10-12', '2025-10-26', NULL),
(10, 'STU005', NULL, '2025-10-15', '2025-10-29', '2025-10-25');

-- Update book status based on current borrowings
UPDATE BOOK SET status = 'Borrowed' 
WHERE book_id IN (
    SELECT DISTINCT book_id FROM BORROW WHERE return_date IS NULL
);
