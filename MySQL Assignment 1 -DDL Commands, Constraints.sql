-- Create a new data base 
CREATE DATABASE EMPLOYEES_DB;
USE  EMPLOYEES_DB;

--- CREATE 
-- CREATE A TABLE
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- CREATE A TABLE
CREATE TABLE  Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100)
    );
    
    -- CREATE A TABLE
    CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    Gender CHAR(1),
	Age INT,
    Hire_date DATE,
	Designation VARCHAR(50),
    Salary DECIMAL(10,2),
    
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    
    location_id INT ,
    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
    );
    
 -- ALTER
ALTER TABLE Employees
ADD email VARCHAR(100);

ALTER TABLE Employees
MODIFY Designation VARCHAR(150);

ALTER TABLE Employees
DROP COLUMN Age ;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining ;

-- RENAME
RENAME TABLE Departments TO Departments_Info ;

RENAME TABLE Location TO Locations ;

-- TRUNCATE
Truncate Table Employees ;

-- DROP
DROP TABLE Employees;

DROP DATABASE EMPLOYEES_DB;


-- Create a new data base 
DROP DATABASE IF EXISTS Employee_DB;
CREATE DATABASE Employee_DB;
USE Employee_DB;


--- CREATE 
-- CREATE A TABLE
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- CREATE A TABLE
CREATE TABLE Locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

 -- CREATE A TABLE
 CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    age INT,
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(150),
    salary DECIMAL(10,2),
    department_id INT,
    location_id INT,
    CONSTRAINT chk_gender
    CHECK (gender IN ('M', 'F')),
    CONSTRAINT chk_age
    CHECK (age >= 18),
    CONSTRAINT fk_department
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
    CONSTRAINT fk_location
    FOREIGN KEY (location_id)
    REFERENCES Locations(location_id)
);