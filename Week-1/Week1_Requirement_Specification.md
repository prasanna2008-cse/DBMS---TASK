# DBMS TASK 1 (WEEK 1)

**Name:** Prasanna T
**Register Number:** RCAS2025BCT053

# REQUIREMENT SPECIFICATION DOCUMENT

## E-Commerce Order Management System

### 1. Introduction

An E-Commerce Order Management System is a database application that keeps track of customers and the business details of an online shopping website. Shoppers register on the website, look through products, place orders and pay online. The website needs one safe place to store all of this data. This document studies the business needs of the system and develops the Customer Management module with MySQL.

### 2. Objectives

- Study how an e-commerce website works.
- List the data needed to manage customers.
- Find the main entities and their attributes.
- Design the Customer table with proper constraints.
- Build the database with MySQL.
- Add and manage customer records with SQL.
- Practice Create, Read, Update and Delete (CRUD) operations.

### 3. Business Problem

An online store must keep customer details like name, email, phone number and address. When these details are kept in notebooks or spreadsheets, the store faces these problems:

- The same customer gets added more than once.
- Finding one customer takes a long time.
- The same detail is written in two different ways.
- Correcting a phone number or address is hard.
- Records get lost or become outdated.

#### 3.1 Proposed Solution

The store can use a relational database. MySQL stores all customer records in tables. Rules like PRIMARY KEY and UNIQUE stop duplicate entries. SQL commands make adding, viewing, changing and removing records simple and reliable.

### 4. Business Process Analysis

The steps in the e-commerce business process:

1. The customer creates an account on the website.
2. The website saves the customer details in the database.
3. The customer searches for products.
4. The customer adds products to the cart and places the order.
5. The website saves the order details.
6. The customer pays online or on delivery.
7. The website stores the payment information.

Every step after registration needs the customer record, so the Customer Management module is the base of the whole system.

### 5. Requirement Analysis

#### 5.1 Why does an e-commerce system need a database?

- It saves customer details in an orderly way.
- It keeps product, order and payment data together.
- It finds customer details in seconds.
- It blocks duplicate email addresses.
- It allows records to be edited or removed when needed.
- It keeps the data correct for billing and delivery.

#### 5.2 What customer details must be stored?

- Customer ID
- Customer Name
- Email
- Phone Number
- Address
- City
- Registration Date

#### 5.3 What operations are needed on customer data?

- Add a new customer record.
- Show all customer records.
- Search customers by city.
- Change a customer's phone number or address.
- Remove a customer who is no longer active.

### 6. Identification of Entities and Attributes

The main entities of the system are listed below. The Customer entity is used in the Week 1 implementation. The other entities are planned for the coming weeks.

#### 6.1 Customer Entity

| Attribute | Description |
| --- | --- |
| Customer_ID | Unique number for each customer |
| Customer_Name | Full name of the customer |
| Email | Customer email address for login and updates |
| Phone | Contact number of the customer |
| Address | House address for delivery |
| City | City where the customer lives |
| Registration_Date | Date the customer created the account |

#### 6.2 Product Entity

| Attribute | Description |
| --- | --- |
| Product_ID | Unique number for each product |
| Product_Name | Name of the product |
| Category | Group of the product, such as electronics or clothes |
| Price | Selling price of the product |
| Stock_Quantity | Number of units left in stock |

#### 6.3 Order Entity

| Attribute | Description |
| --- | --- |
| Order_ID | Unique number for each order |
| Customer_ID | Customer who placed the order |
| Order_Date | Date the order was placed |
| Total_Amount | Total value of the order |
| Order_Status | Current stage of the order, such as placed, shipped or delivered |

#### 6.4 Payment Entity

| Attribute | Description |
| --- | --- |
| Payment_ID | Unique number for each payment |
| Order_ID | Order that this payment belongs to |
| Payment_Date | Date of the payment |
| Payment_Method | Way of paying, such as UPI, card or cash on delivery |
| Payment_Status | Whether the payment is paid or pending |
| Amount | Amount paid |

#### 6.5 Seller Entity

| Attribute | Description |
| --- | --- |
| Seller_ID | Unique number for each seller |
| Seller_Name | Name of the seller or shop |
| Email | Seller email address |
| Phone | Seller contact number |
| Address | Seller shop address |

### 7. Relationships Between Entities

- One customer can place many orders.
- Every order belongs to one customer.
- One order can contain many products.
- One product can be part of many orders.
- Every order has one payment.
- One seller can sell many products.

These links help in building the full relational database in the next modules.

### 8. Customer Table Design

The Customer table is planned as follows.

| Attribute | Data Type | Constraint |
| --- | --- | --- |
| Customer_ID | INT | PRIMARY KEY |
| Customer_Name | VARCHAR(100) | NOT NULL |
| Email | VARCHAR(100) | UNIQUE |
| Phone | VARCHAR(15) | None |
| Address | VARCHAR(255) | None |
| City | VARCHAR(50) | None |
| Registration_Date | DATE | None |

#### 8.1 Constraints Used

- PRIMARY KEY: Gives every customer a unique ID.
- NOT NULL: The customer name must always have a value.
- UNIQUE: The same email cannot be used by two customers.

### 9. Database Implementation

The database is built with MySQL. The database name is ECommerceOrderDB and the table name is Customer.

1. Created the ECommerceOrderDB database.
2. Created the Customer table with the right data types.
3. Added PRIMARY KEY, NOT NULL and UNIQUE constraints.
4. Inserted 10 sample customer records.
5. Displayed the records with SELECT.
6. Searched for customers from Chennai.
7. Updated the phone number of one customer.
8. Deleted one inactive customer record.

### 10. CRUD Operations

CRUD stands for the four basic operations on data.

| Operation | SQL Command | Purpose |
| --- | --- | --- |
| Create | INSERT | Adds new customer records |
| Read | SELECT | Shows customer records |
| Update | UPDATE | Changes existing customer details |
| Delete | DELETE | Removes customer records |

#### 10.1 SQL Commands Used

Create the database:

```sql
CREATE DATABASE ECommerceOrderDB;
USE ECommerceOrderDB;
SHOW DATABASES;
```

Create the Customer table:

```sql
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
```

Create - Insert a new customer record:

```sql
INSERT INTO Customer
(Customer_ID, Customer_Name, Email, Phone, Address, City, Registration_Date)
VALUES
(111, 'Sample Customer', 'sample.customer@gmail.com', '9000045678', '5 Main Road', 'Chennai', '2026-02-03');
```

Read - Show all customers:

```sql
SELECT * FROM Customer;
```

Search - Find customers from one city:

```sql
SELECT * FROM Customer WHERE City = 'Chennai';
```

Update - Change a customer phone number:

```sql
UPDATE Customer SET Phone = '9000034567' WHERE Customer_ID = 101;
```

Delete - Remove an inactive customer:

```sql
DELETE FROM Customer WHERE Customer_ID = 110;
```

The full SQL file (`ECommerceOrderDB.sql`) has all 10 sample records and every command in order.

### 11. Expected Outcome

- All customer details are stored in a clear table.
- Two customers cannot have the same email.
- Customer records are easy to find.
- Phone numbers and addresses can be changed at any time.
- Inactive customers can be removed.
- The database is ready for the Product, Order and Payment modules.

### 12. Conclusion

The requirement study explained how an e-commerce website works and what data it needs. The main entities and their attributes were identified. The Customer table was designed with proper data types and constraints, and it was built with MySQL. Sample records were added and all four CRUD operations were tested. This module forms the base for the Product Management, Order Management and Payment Management modules in the next weeks.
