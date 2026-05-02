-- Create Database
CREATE DATABASE IF NOT EXISTS fraud_db;
USE fraud_db;

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    account_created DATE,
    city VARCHAR(50)
);

-- Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    transaction_date DATETIME,
    location VARCHAR(50),
    payment_method VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Index for performance
CREATE INDEX idx_amount ON Transactions(amount);