     #Part C – TRUNCATE TABLE

Use college_db;
create table department_copy as select * from department;
select * from department;

TRUNCATE TABLE department_copy;
SELECT COUNT(*) FROM department_copy;

/*
Q. 14:
DELETE and TRUNCATE are SQL commands used to remove records from a table. 
DELETE allows selective deletion using the WHERE clause and can be rolled back within a transaction. 
TRUNCATE removes all records at once, is generally faster, does not support WHERE, and resets the AUTO_INCREMENT counter. 
TRUNCATE cannot normally be rolled back in MySQL.

Q. 15:
A FOREIGN KEY establishes a relationship between parent and child tables and maintains referential integrity. 
In our database, department is the parent table and student is the child table.
When we try to truncate the department table, MySQL generates Error Code 1701, because the department table is referenced by a FOREIGN KEY in the student table.
Safe workaround: First delete the records from the child table (student) and then delete the records from the parent table (department) using DELETE commands.
*/

        # Part D 

# Q.16:

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test VALUES (1, 'Testing table');
DROP TABLE temp_test;
SHOW TABLES;

#Q.17:

DROP TABLE IF EXISTS department_copy;
/*
The DROP TABLE IF EXISTS command is used to delete a table only if it exists in the database. 
If the table does not exist, MySQL does not generate an error. 
The IF EXISTS clause is useful in lab scripts because they may be executed multiple times. 
It prevents unnecessary errors when a table has already been deleted.
*/

#Q.18:
/*
The department table is a parent table, and the student table is a child table that references it through a FOREIGN KEY. 
MySQL prevents dropping the department table while the foreign key constraint exists because it would break referential integrity.

1. First, remove the FOREIGN KEY constraint from the student table or delete the dependent student records.
2. Ensure that no foreign key references remain.
3. Then, the department table can be dropped.

MySQL prevents dropping a parent table that is referenced by another table through a FOREIGN KEY constraint. 
This restriction maintains database consistency.
*/

          #Part E 
#Q.19:
USE library_db;

SHOW TABLES;
describe book;
describe member;

CREATE INDEX idx_book_title ON book(title);
ALTER TABLE book ADD publisher VARCHAR(80);
ALTER TABLE book RENAME COLUMN publisher TO publisher_name;
DESCRIBE book;

#Q.20:
TRUNCATE TABLE book;
SELECT COUNT(*) AS total_records FROM book;
/*
The TRUNCATE TABLE command is used to remove all records from a table without deleting its structure. 
It also automatically resets the AUTO_INCREMENT counter to 1 in MySQL.
It is preferable to DELETE in this situation because DELETE does not automatically reset the AUTO_INCREMENT counter, 
whereas TRUNCATE removes all records and resets the counter in a single operation.
*/

/*
Q.21:
ALTER TABLE is generally preferred over DROP TABLE when modifying a table in a production database for the following reasons:
1. Preserves existing data: ALTER TABLE modifies the table structure without intentionally deleting existing records.
2. Maintains database relationships: It helps preserve existing constraints, indexes and foreign key relationships, 
reducing the risk of data loss and breaking dependencies.

When DROP TABLE is acceptable:
Dropping and recreating a table is acceptable when the table is only used for temporary testing or when it contains unnecessary data that can be safely deleted.

ALTER TABLE is safer and more suitable for production databases because it modifies the existing structure while preserving important data and relationships.
*/