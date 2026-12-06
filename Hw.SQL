-- Create database
CREATE DATABASE EmployeeDB;
USE EmployeeDB;

-- Create tables
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    job_title VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2),
    department_id INT,
    job_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

-- Insert departments
INSERT INTO departments(department_name, location)
VALUES ('HR', 'San Diego'), ('IT', 'Los Angeles'), ('Sales', 'San Francisco');

-- Insert jobs
INSERT INTO jobs(job_title)
VALUES ('Manager'), ('Developer'), ('Sales Executive');

-- Insert random employees
INSERT INTO employees(first_name, last_name, email, hire_date, salary, department_id, job_id)
VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 60000.00, 1, 1),
       ('Jane', 'Smith', 'jane.smith@example.com', '2022-06-20', 75000.00, 2, 2),
       ('Bob', 'Johnson', 'bob.j@example.com', '2021-11-10', 55000.00, 3, 3),
       ('Alice', 'Williams', 'alice.w@example.com', '2020-03-05', 80000.00, 1, 1),
       ('Mark', 'Brown', 'mark.b@example.com', '2019-08-12', 50000.00, 2, 2);

-- Optional: Show all data
SELECT * FROM employees;

