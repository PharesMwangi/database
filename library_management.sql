-- Library Management
-- create database
CREATE DATABASE library;

USE  library;

-- users table
CREATE TABLE IF NOT EXISTS users(
user_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(20),
membership_date DATE,
membership_type VARCHAR(100) NOT NULL);

-- staff table
CREATE TABLE IF NOT EXISTS staff(
staff_id INT PRIMARY KEY AUTO_INCREMENT, 
name VARCHAR(100) NOT NULL,
role ENUM('ADMIN', 'LIBRARIAN'),
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(20));

-- authors table
CREATE TABLE IF NOT EXISTS author(
author_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL);

--  book category table
CREATE TABLE IF NOT EXISTS category(
category_id INT PRIMARY KEY AUTO_INCREMENT,
category_name VARCHAR(100) NOT NULL);

-- books table
CREATE TABLE IF NOT EXISTS books(
book_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR (100) NOT NULL,
author_id INT,
isbn VARCHAR(50),
category_id INT,
language VARCHAR(50),
total_copies INT NOT NULL,
available_copies INT NOT NULL,
FOREIGN KEY (author_id) REFERENCES author(author_id),
FOREIGN KEY(category_id) REFERENCES category(category_id));

-- book-authors table
CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (author_id) REFERENCES author(author_id)
);

-- borrowing table
CREATE TABLE IF NOT EXISTS borrowing(
borrow_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
book_id INT,
staff_id INT,
borrow_date DATETIME,
due_date DATE,
return_date DATE,
status ENUM('Pending', 'Borrowed', 'Returned', 'Cancelled', 'Overdue'),
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY(book_id) REFERENCES books(book_id),
FOREIGN KEY (staff_id) REFERENCES staff(staff_id));

-- reservations table
CREATE TABLE reservations(
reservation_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT,
book_id INT,
reservation_date DATETIME,
status ENUM('Pending', 'Fulfilled', 'Canceled'),
FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY(book_id) REFERENCES books(book_id));

-- logs table
CREATE TABLE system_logs(
log_id INT PRIMARY KEY AUTO_INCREMENT,
staff_id INT,
action VARCHAR(250),
timestamp TIMESTAMP,
FOREIGN KEY (staff_id) REFERENCES staff(staff_id));