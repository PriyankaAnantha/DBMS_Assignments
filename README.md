# 🎓 DBMS Library Management System - Solution

**Student:** Priyanka A  
**Instructor:** Sir Dineshkumar  


---

## 🎯 Quick Start

### For Assignment 1 (Database Design)

1. **Create the database and tables:**
   ```bash
   mysql -u root -p < 1_create_tables.sql
   ```

2. **Insert sample data:**
   ```bash
   mysql -u root -p < 2_insert_data.sql
   ```


### For Assignment 2 (Queries)

```bash
# Run all queries in sequence
mysql -u root -p library_mgmt_system < 4_easy_queries.sql
mysql -u root -p library_mgmt_system < 5_medium_queries.sql
mysql -u root -p library_mgmt_system < 6_hard_queries.sql
```

---

## 📁 Folder Structure for Submission

```
📦 DBMS_Assignments/
│
|
├─ DBMS_Library_Management_1.pdf
├─ DBMS_Library_Management_2.pdf
|
├─📁 Assignment_1_PRN_LibraryManagement/
│  ├── 1_create_tables.sql
│  ├── 2_insert_data.sql
│  ├── 3_alter_drop_operations.sql
│  ├── Assignment1_Report.pdf
│  └── ER_Diagram.pdf
│
├─📁 Assignment_2_PRN_LibraryManagement/
│  ├── 4_easy_queries.sql (20 queries)
│  ├── 5_medium_queries.sql (20 queries)
│  └── 6_hard_queries.sql (15 + 10 bonus queries)
│
└── README.md (This file)
```


---

## 📊 Database Overview

### Tables Created
1. **ADDRESS** - Central location storage (20 addresses)
2. **CATEGORY** - Book categories (5 categories)
3. **AUTHOR** - Author information (5 authors)
4. **PUBLISHER** - Publisher details (5 publishers)
5. **BOOK** - Book catalog (10 books)
6. **STUDENT** - Student members (10 students)
7. **FACULTY** - Faculty members (5 faculty)
8. **BORROW** - Transaction records (20 transactions)

### Key Constraints Implemented
✅ Primary Keys (with AUTO_INCREMENT)  
✅ Foreign Keys (proper referential integrity)  
✅ UNIQUE constraints (emails, phones, ISBNs)  
✅ CHECK constraints (dates, formats, values)  
✅ REGEXP validation (Indian phone/pincode format)  
✅ ENUM types (book status)  
✅ DEFAULT values  

- ✅ Normalized to 3NF
- ✅ Scalable design
- ✅ Proper indexing
- ✅ Data validation at DB level
- ✅ Clear naming conventions

---

## 📝 Assignment Requirements Met

### Assignment 1 Deliverables
- [x] ER Diagram
- [x] Normalized Schema (3NF)
- [x] DDL scripts (CREATE TABLE)
- [x] DML scripts (INSERT INTO)
- [x] ALTER/DROP/TRUNCATE examples
- [x] Comprehensive report with design choices

### Assignment 2 Deliverables
- [x] 20 EASY queries
- [x] 20 MEDIUM queries
- [x] 15 HARD queries
- [x] 5 Date function bonus queries
- [x] 5 Window function bonus queries

---

## 🛠️ Technical Highlights

### Advanced SQL Features Used

**Assignment 1:**
- Table creation with dependency ordering
- Complex CHECK constraints
- REGEXP pattern matching
- ENUM data types
- Composite foreign key relationships

**Assignment 2:**
- Window functions (RANK, ROW_NUMBER, NTILE)
- Common Table Expressions (CTE)
- Correlated subqueries
- Date arithmetic and functions
- Moving averages
- Percentile calculations

---


## ⚡ Performance Considerations

- Indexes on primary and foreign keys
- Efficient query structures
- Proper use of JOINs vs subqueries
- Window functions for ranking (more efficient than multiple queries)

---

## 🔒 Data Integrity

### Enforced at Database Level
- Unique emails and phone numbers
- Valid Indian phone numbers (10 digits, starting 6-9)
- Valid pincodes (6 digits, starting 1-9)
- Publication years between 1800-2025
- Due dates must be after borrow dates
- Exclusive student OR faculty borrowing

---

## 📚 Sample Queries Showcase

### Easy Level Example
```sql
-- List all book titles and their corresponding categories
SELECT b.title, c.name AS category
FROM BOOK b
JOIN CATEGORY c ON b.category_id = c.category_id;
```

### Medium Level Example
```sql
-- Find students whose borrow count is above average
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
);
```

### Hard Level Example
```sql
-- Top 2 most active borrowers per category using window functions
WITH CategoryBorrowCounts AS (
    SELECT 
        c.name AS category_name,
        COALESCE(s.name, f.name) AS member_name,
        COUNT(br.borrow_id) AS borrow_count,
        ROW_NUMBER() OVER (PARTITION BY c.category_id 
                          ORDER BY COUNT(br.borrow_id) DESC) AS rank_num
    FROM BORROW br
    JOIN BOOK bk ON br.book_id = bk.book_id
    JOIN CATEGORY c ON bk.category_id = c.category_id
    LEFT JOIN STUDENT s ON br.student_id = s.student_id
    LEFT JOIN FACULTY f ON br.faculty_id = f.faculty_id
    GROUP BY c.category_id, c.name, member_name
)
SELECT category_name, member_name, borrow_count
FROM CategoryBorrowCounts
WHERE rank_num <= 2;
```

---

## 🎯 Testing Tips

1. **Verify table creation:**
   ```sql
   SHOW TABLES;
   DESCRIBE BOOK;
   ```

2. **Check constraints:**
   ```sql
   SHOW CREATE TABLE BORROW;
   ```

3. **Validate data:**
   ```sql
   SELECT COUNT(*) FROM BOOK;  -- Should return 10
   SELECT COUNT(*) FROM BORROW;  -- Should return 20
   ```

4. **Test queries:**
   - Start with easy queries
   - Gradually move to complex ones
   - Verify results make logical sense

---

## 📌 Important Notes

1. **Database Name:** `library_mgmt_system`
2. **File Encoding:** UTF-8
3. **Line Endings:** Unix (LF)
4. **SQL Compatibility:** MySQL 8.0+


---

## 🚨 Common Issues & Solutions

**Issue:** Foreign key constraint fails  
**Solution:** Execute scripts in order (1 → 2 → 3)

**Issue:** Syntax error in CREATE TABLE  
**Solution:** Check MySQL version (needs 8.0+ for certain features)

---


## ✨ Credits

**By:** Priyanka A  
**Course:** Placement Training 
**Semester:** SEVEN 
**Academic Year:** 2025  

---

## 📜 License

This code is created for academic purposes as part of DBMS coursework.
This project is licensed under the [MIT License](LICENSE.md).

