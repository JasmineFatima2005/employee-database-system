CREATE DATABASE employee_db;
USE employee_db;

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100),
    position VARCHAR(50),
    salary INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name)
VALUES ('HR'), ('IT'), ('Finance'), ('Marketing');

INSERT INTO employees (emp_name, position, salary, dept_id)
VALUES
('Rahul','Manager',60000,1),
('Anita','Developer',50000,2),
('Arjun','Accountant',45000,3),
('Priya','Designer',40000,4);