-- DBMS Task 1 (Week 1): E-Commerce Order Management System
-- Customer Management module
-- Name: Prasanna T
-- Register Number: RCAS2025BCT053

CREATE DATABASE ECommerceOrderDB;
USE ECommerceOrderDB;
SHOW DATABASES;

CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(255),
    City VARCHAR(50),
    Registration_Date DATE
);

DESCRIBE Customer;
SELECT * FROM Customer;

INSERT INTO Customer
(Customer_ID, Customer_Name, Email, Phone, Address, City, Registration_Date)
VALUES
(101, 'Naveen Kumar', 'naveen.kumar@gmail.com', '9840012345', '12/3 Gandhi Street, Porur', 'Chennai', '2026-01-04'),
(102, 'Keerthana S', 'keerthana.s@gmail.com', '9840012346', '45 Lakshmi Nagar, Peelamedu', 'Coimbatore', '2026-01-07'),
(103, 'Vishal Menon', 'vishal.menon@gmail.com', '9840012347', '8 Bharathi Street, KK Nagar', 'Chennai', '2026-01-09'),
(104, 'Harini Raj', 'harini.raj@gmail.com', '9840012348', '23 West Masi Street', 'Madurai', '2026-01-11'),
(105, 'Dinesh Babu', 'dinesh.babu@gmail.com', '9840012349', '56 Sai Baba Colony', 'Coimbatore', '2026-01-14'),
(106, 'Swetha Priya', 'swetha.priya@gmail.com', '9840012350', '9 Kasturibai Nagar, Adyar', 'Chennai', '2026-01-16'),
(107, 'Manoj Kumar', 'manoj.kumar@gmail.com', '9840012351', '31 Omalur Main Road', 'Salem', '2026-01-19'),
(108, 'Janani Devi', 'janani.devi@gmail.com', '9840012352', '17 Williams Road, Cantonment', 'Trichy', '2026-01-21'),
(109, 'Ramesh Chandra', 'ramesh.chandra@gmail.com', '9840012353', '4 Perundurai Road', 'Erode', '2026-01-24'),
(110, 'Deepika R', 'deepika.r@gmail.com', '9840012354', '62 GST Road, Chromepet', 'Chennai', '2026-01-26');

SELECT * FROM Customer;

-- Search customers by city
SELECT * FROM Customer WHERE City = 'Chennai';

-- Update phone number of one customer
UPDATE Customer SET Phone = '9000034567' WHERE Customer_ID = 101;
SELECT * FROM Customer WHERE Customer_ID = 101;

-- Delete an inactive customer
DELETE FROM Customer WHERE Customer_ID = 110;
SELECT * FROM Customer;
