-- Library Management System Database
-- Author: Priyanka A
-- Database Creation and Table Definitions

CREATE DATABASE IF NOT EXISTS library_mgmt_system;
USE library_mgmt_system;

-- Address table stores location information
CREATE TABLE ADDRESS (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    street VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    pincode CHAR(6) NOT NULL CHECK (pincode REGEXP '^[1-9][0-9]{5}$'),
    country VARCHAR(50) DEFAULT 'India' NOT NULL
);

-- Category table defines book subject areas
CREATE TABLE CATEGORY (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    description VARCHAR(255) DEFAULT 'No description available.'
);

-- Author table stores author information
CREATE TABLE AUTHOR (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL
);

-- Publisher table with address reference
CREATE TABLE PUBLISHER (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    phone CHAR(10) NOT NULL CHECK (phone REGEXP '^[6-9][0-9]{9}$'),
    address_id INT UNIQUE,
    FOREIGN KEY (address_id) REFERENCES ADDRESS(address_id)
);

-- Book table with all metadata
CREATE TABLE BOOK (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL UNIQUE,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    publication_year INT NOT NULL CHECK (publication_year > 1800 AND publication_year <= 2025),
    pages INT CHECK (pages > 0),
    status ENUM('Available', 'Borrowed', 'Maintenance', 'Lost') NOT NULL DEFAULT 'Available',
    publisher_id INT,
    category_id INT,
    author_id INT,
    FOREIGN KEY (publisher_id) REFERENCES PUBLISHER(publisher_id),
    FOREIGN KEY (category_id) REFERENCES CATEGORY(category_id),
    FOREIGN KEY (author_id) REFERENCES AUTHOR(author_id)
);

-- Student table for library members
CREATE TABLE STUDENT (
    student_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@(gmail|yahoo)+\.(com|edu\.in|co\.in)$'),
    phone CHAR(10) NOT NULL CHECK (phone REGEXP '^[6-9][0-9]{9}$'),
    admission_year INT CHECK (admission_year >= 2015 AND admission_year <= 2025),
    address_id INT,
    FOREIGN KEY (address_id) REFERENCES ADDRESS(address_id)
);

-- Faculty table for library members
CREATE TABLE FACULTY (
    faculty_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@(gmail|yahoo)+\.(com|edu\.in|co\.in)$'),
    phone CHAR(10) NOT NULL CHECK (phone REGEXP '^[6-9][0-9]{9}$'),
    department VARCHAR(100) NOT NULL,
    address_id INT,
    FOREIGN KEY (address_id) REFERENCES ADDRESS(address_id)
);

-- Borrow table tracks book lending
CREATE TABLE BORROW (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    student_id VARCHAR(20),
    faculty_id VARCHAR(20),
    borrow_date DATE NOT NULL DEFAULT (CURDATE()),
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id),
    FOREIGN KEY (faculty_id) REFERENCES FACULTY(faculty_id),
    CONSTRAINT chk_due_date CHECK (due_date > borrow_date),
    CONSTRAINT chk_member_type CHECK (
        (student_id IS NOT NULL AND faculty_id IS NULL) OR
        (student_id IS NULL AND faculty_id IS NOT NULL)
    )
);
