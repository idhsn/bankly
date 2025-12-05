CREATE DATABASE BANKLY_db;
USE BANKLY_db;

CREATE TABLE Customers(
    customer_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    full_name VARCHAR(250),
    email VARCHAR(250) UNIQUE,
    phone VARCHAR(250),
    registration_date DATETIME
);

CREATE TABLE advisor(
    advisor_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    full_name VARCHAR (250),
    email VARCHAR(250) UNIQUE
);

CREATE TABLE accounts(
    account_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    account_number VARCHAR (250),
    balence DECIMAL(15,2) ,
    account_type VARCHAR(250),
    customerid INT,
    advisorid INT ,
    FOREIGN KEY (customerid) REFERENCES Customers(customer_id),
    FOREIGN KEY (advisorid) REFERENCES advisor(advisor_id)
);

CREATE TABLE transactions(
    transaction_id INT AUTO_INCREMENT PRIMARY KEY  NOT NULL,
    amount DECIMAL (12,2),
    transaction_type VARCHAR(50),
    transaction_date DATETIME,
    accountid int ,
    FOREIGN KEY (accountid) REFERENCES accounts(account_id)
);

INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Omar Bennani' , 'omar.bennani@gmail.com' , '0612345678', '2024-02-15 10:30:00');
INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Fatima Zahra Alami' , 'fatima.alami@yahoo.com' , '0654432211', '2023-10-05 09:15:00');
INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Mehdi Tazi' , 'mehdi.tazi@gmail.com' , '0688997744', '2024-06-12 14:45:00');
INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Amina Idrissi' , 'amina.idrissi@gmail.com' , '0678123499', '2023-08-20 16:30:00');
INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Rachid Chraibi' , 'rachid.chraibi@gmail.com' , '0667125400', '2024-04-08 08:00:00');
INSERT INTO customers( full_name, Email , Phone , Registration_date )
VALUE('Laila Fassi' , 'laila.fassi@hotmail.com' , '0644553322', '2025-01-10 12:20:00');

INSERT INTO advisor(full_name,email)
VALUE('Nadia Berrada','nadia.berrada@bankly.com');
INSERT INTO advisor(full_name,email)
VALUE('Hassan El Ouardi','hassan.ouardi@bankly.com');
INSERT INTO advisor(full_name,email)
VALUE('Sanaa Benjelloun','sanaa.benjelloun@bankly.com');

INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC1001',12500.75,'Checking', 1 , 1);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC1002',28000.00,'Savings', 1 , 2);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC2001',450.80,'Checking', 2 , 3);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC3001',-85.00,'Checking', 3, 1);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC3002',15600.50,'Business', 3 , 2);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC4001',9200.00,'Savings', 4 , 2);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC5001',1850.25,'Checking',5, 3);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC6001',22000.00,'Savings', 6 , 1);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC2002',-120.50,'Checking', 2 , 1);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC4002',11500.00,'Business', 4, 3);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC5002',3400.75,'Savings', 5 , 2);
INSERT INTO accounts( account_number , balence , account_type , customerid , advisorid )
VALUE('ACC1003',750.00,'Checking', 1 , 3);

INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('350.00','debit','2025-01-15 09:45:00',1);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('1500.00','credit','2025-01-16 14:30:00',1);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('250.00','credit','2025-02-10 08:20:00',3);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('800.00','debit','2025-02-18 16:45:00',3);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('12000.00','credit','2025-03-05 10:15:00',2);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('5500.00','credit','2025-03-20 11:30:00',2);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('7800.00','credit','2025-04-12 15:00:00',6);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('3200.00','debit','2025-05-08 09:30:00',6);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('4700.00','credit','2025-06-15 13:45:00',5);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('6300.00','credit','2025-07-22 17:20:00',5);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('2100.00','credit','2025-08-10 12:00:00',8);
INSERT INTO transactions(amount,transaction_type,transaction_date,accountid)
VALUE('950.00','debit','2025-09-14 10:30:00',8);
