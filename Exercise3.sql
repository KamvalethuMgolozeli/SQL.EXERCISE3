-- Create a new database to store all of our tables
create database global_diversity;

-- Create the employees table
-- This table is to store information about each worker in the company
CREATE TABLE `global_diversity`.`employees` (
  `employee_id` INT not NULL AUTO_INCREMENT,  -- Unique ID for each employee
  `name` VARCHAR(45) NULL,                    -- Employee's full names
  `email` VARCHAR(45) NULL,                   -- Employee's email
  `phone` INT NULL,                           -- Employee's phone number
  `department_id` INT NULL,                   -- Employee's link to a department
  PRIMARY KEY (`employee_id`)                 -- Sets employee_id as the main identifier
);

-- Create the departments table
-- This table stores all departments inside the company
CREATE TABLE `global_diversity`.`departments` (
  `departments_id` INT NOT NULL AUTO_INCREMENT, -- Unique ID for each department
  `department_name` VARCHAR(45) NULL,           -- Name of the department
  `location` VARCHAR(45) NULL,                  -- Location of the department (will be moved later)
  PRIMARY KEY (`departments_id`)
);

-- Create the department_heads table
-- This table is to store who is the head of each department
CREATE TABLE `global_diversity`.`department_heads` (
  `head_id` INT NOT NULL,              -- Unique ID for each department head
  `name` VARCHAR(45) NULL,             -- Name of the department head
  `department_id` VARCHAR(45) NULL,    -- The department this person leads
  PRIMARY KEY (`head_id`)
);

-- Insert sample employees into the employees table
insert into employees
values
  (1, 'Thandiwe Mkhize', 'thandiwe@mzansi.com', 0834567890, 201),
  (2, 'Sipho Dlamini', 'sipho@mzansi.com', 0732345678, 202),
  (3, 'Nosipho Ngcobo', 'nosipho@mzansi.com', 0613456789, 203),
  (4, 'Johan van der Merwe', 'johan@mzansi.com', 0824567890, 201),
  (5, 'Zanele Molefe', 'zanele@mzansi.com', 0711234567, 204);

-- Insert departments into the departments table
insert into departments
values
  (201, 'Human Resources', 'Johannesburg'),
  (202, 'IT', 'Cape Town'),
  (203, 'Marketing', 'Durban'),
  (204, 'Finance', 'Pretoria');

-- Insert department head names and the departments they manage
insert into department_heads
values
  (1, 'Lerato Khumalo', 201),
  (2, 'Themba Ndlovu', 202),
  (3, 'Fatima Patel', 203),
  (4, 'Peter Mabena', 204);

-- 1. Get the names and emails of employees in the IT department
select
name,
email
from employees
join departments on employees.department_id = departments.departments_id
where department_name ='IT';

-- 2. Count how many employees are in each department
select
departments.department_name,
        count(employees.employee_id) as total_employees
from departments
left join employees on departments.departments_id = employees.department_id
group by departments.departments_id, departments.department_name;

-- 3. List each department with the name of its department head
select
departments.department_name,
department_heads.name as head_name  
from departments
left join department_heads
on departments.departments_id = department_heads.department_id;

-- Update an employee's phone number
update employees
set phone = 0845678901
where employee_id = 4;

-- Delete an employee by name
delete from employees
where name = 'Zanele Molefe';

-- Create a new user who will access the database
create user 'mzansi_user' identified by 'securePass456';

-- Give the user permission to read and insert data
grant select, insert on mzansi_company.* to 'mzansi_user';

-- Remove the insert permission from the user
revoke insert on mzansi_company.* from 'mzansi_user';

-- Create a new table for department locations (normalization step)
CREATE TABLE `global_diversity`.`locations` (
  `location_id` INT NOT NULL AUTO_INCREMENT, -- Unique ID for the location
  `location_name` VARCHAR(45) NULL,          -- Name of the location (e.g., Cape Town)
  `department_id` VARCHAR(45) NULL,          -- Links back to the department
  PRIMARY KEY (`location_id`)
);

-- Copy location data from departments into the new locations table
INSERT INTO locations (location_name, department_id)
SELECT location, departments_id
FROM departments;

-- Remove the location column from departments after moving it
ALTER TABLE departments
DROP COLUMN location;