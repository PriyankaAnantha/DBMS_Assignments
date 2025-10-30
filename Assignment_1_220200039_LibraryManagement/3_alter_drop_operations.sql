-- Library Management System - DDL Operations
-- Author: Priyanka A
-- Demonstrates ALTER, DROP, RENAME, and TRUNCATE operations

USE library_mgmt_system;

-- ALTER operations: Adding columns
ALTER TABLE BOOK
ADD COLUMN edition VARCHAR(20) DEFAULT 'First Edition';

-- ALTER operations: Modifying column definition
ALTER TABLE PUBLISHER
MODIFY COLUMN phone VARCHAR(15);

-- ALTER operations: Adding constraints
ALTER TABLE STUDENT
ADD CONSTRAINT unique_student_phone UNIQUE (phone);

ALTER TABLE FACULTY
ADD CONSTRAINT unique_faculty_phone UNIQUE (phone);

-- ALTER operations: Dropping constraints
ALTER TABLE STUDENT
DROP INDEX unique_student_phone;

ALTER TABLE FACULTY
DROP INDEX unique_faculty_phone;

-- RENAME operation: Renaming table
ALTER TABLE BORROW
RENAME TO ISSUE_RECORD;

-- TRUNCATE operation: Clearing table data
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE ISSUE_RECORD;
SET FOREIGN_KEY_CHECKS = 1;

-- DROP operations: Removing tables in reverse dependency order
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS ISSUE_RECORD;
DROP TABLE IF EXISTS BOOK;
DROP TABLE IF EXISTS STUDENT;
DROP TABLE IF EXISTS FACULTY;
DROP TABLE IF EXISTS AUTHOR;
DROP TABLE IF EXISTS CATEGORY;
DROP TABLE IF EXISTS PUBLISHER;
DROP TABLE IF EXISTS ADDRESS;

SET FOREIGN_KEY_CHECKS = 1;
