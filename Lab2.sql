-- створення бази даних
CREATE DATABASE IF NOT EXISTS PawnshopDB;
USE PawnshopDB;

-- таблиця клієнтів
CREATE TABLE Client (
    ClientID INT AUTO_INCREMENT PRIMARY KEY,
    LastName VARCHAR(50) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50),
    PassportNumber VARCHAR(20) UNIQUE NOT NULL,
    Address VARCHAR(100),
    Phone VARCHAR(20)
);

-- таблиця працівників
CREATE TABLE Employee (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    LastName VARCHAR(50) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    Position VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- таблиця товарів
CREATE TABLE Item (
    ItemID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Description TEXT,
    EstimatedValue DECIMAL(10,2),
    Status ENUM('Застава', 'Власність ломбарду', 'Продано') DEFAULT 'Застава'
);

-- таблиця договорів
CREATE TABLE Contract (
    ContractID INT AUTO_INCREMENT PRIMARY KEY,
    ClientID INT NOT NULL,
    EmployeeID INT NOT NULL,
    ItemID INT NOT NULL,
    ContractDate DATE NOT NULL,
    LoanAmount DECIMAL(10,2) NOT NULL,
    Commission DECIMAL(10,2),
    ReturnDate DATE,
    IsRedeemed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_contract_client FOREIGN KEY (ClientID) REFERENCES Client(ClientID),
    CONSTRAINT fk_contract_employee FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    CONSTRAINT fk_contract_item FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
);

-- таблиця історії зміни цін на товар
CREATE TABLE ItemPrice (
    PriceID INT AUTO_INCREMENT PRIMARY KEY,
    ItemID INT NOT NULL,
    PriceDate DATE NOT NULL,
    PriceValue DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_price_item FOREIGN KEY (ItemID) REFERENCES Item(ItemID)
);