create database BankingDB;
use BankingDB;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);
DESC CUSTOMERS;
use bankingdb;
show tables;

desc accounts;
ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);
ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);
ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;
ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Accounts 
ADD COLUMN BranchID int;

ALTER TABLE Branches
ADD constraint pk_branchid
primary key(branchID);

ALTER TABLE Accounts 
ADD constraint fk_branchid
foreign key (branchID)
REFERENCEs Branches(branchid);

alter table transactions
add column accountid int;
desc accounts;

alter table accounts
add constraint pk_accounts
primary key (accountid);

alter table transactions
add constraint fk_accId
foreign key (accountid)
references accounts(accountid);

desc loans;
alter table loans
add constraint pk_loanid
primary key (loanid);

alter table loans
add column customerId int;

alter table loans
add constraint fk_cusId
foreign key (customerId)
references customers(customerid);