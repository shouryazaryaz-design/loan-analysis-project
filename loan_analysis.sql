CREATE DATABASE loan_analysis;
USE loan_analysis;

CREATE TABLE loan_applications (
application_id VARCHAR(10),
customer_id VARCHAR(10),
loan_amount INT,
loan_type VARCHAR(50),
income INT,
credit_score INT,
loan_status VARCHAR(20),
region VARCHAR(20)
);

INSERT INTO loan_applications VALUES
('L101','C201',450000,'Home Loan',60000,750,'Approved','South'),
('L102','C202',200000,'Personal Loan',35000,680,'Rejected','North'),
('L103','C203',130000,'Car Loan',43000,720,'Approved','East'),
('L104','C204',170000,'Personal Loan',27000,650,'Rejected','West'),
('L105','C205',600000,'Home Loan',75000,800,'Approved','South'),
('L106','C206',300000,'Car Loan',28000,710,'Approved','North'),
('L107','C201',180000,'Personal Loan',40000,760,'Approved','South'),
('L108','C202',270000,'Car Loan',32000,690,'Rejected','East'),
('L109','C203',730000,'Home Loan',70000,730,'Approved','West'),
('L110','C204',820000,'Personal Loan',55000,640,'Rejected','South');

SELECT * FROM loan_applications;

SELECT loan_status, COUNT(*) AS total
FROM loan_applications
GROUP BY loan_status;

SELECT region, SUM(loan_amount) AS total_loan
FROM loan_applications
GROUP BY region;

SELECT loan_type,
       SUM(loan_amount) AS total_loan,
       AVG(income) AS avg_income
FROM loan_applications
GROUP BY loan_type;

SELECT loan_status,
       AVG(credit_score) AS avg_score
FROM loan_applications
GROUP BY loan_status;

SELECT *
FROM loan_applications
WHERE loan_status = 'Rejected'
AND credit_score < 700;

SELECT *
FROM loan_applications
ORDER BY loan_amount DESC;

CREATE TABLE customers (
customer_id VARCHAR(10),
customer_name VARCHAR(50),
age INT,
city VARCHAR(50),
employment_type VARCHAR(50)
);

INSERT INTO customers VALUES
('C201','Rahul Sharma',30,'Hyderabad','Salaried'),
('C202','Priya Verma',28,'Delhi','Self-Employed'),
('C203','Amit Patel',35,'Mumbai','Salaried'),
('C204','Sneha Reddy',32,'Hyderabad','Business'),
('C205','Arjun Singh',40,'Bangalore','Salaried'),
('C206','Neha Gupta',29,'Pune','Salaried');

SELECT l.application_id,
       c.customer_name,
       l.loan_amount,
       l.loan_status
FROM loan_applications l
JOIN customers c
ON l.customer_id = c.customer_id;

SELECT c.customer_name,
       SUM(l.loan_amount) AS total_loan
FROM loan_applications l
JOIN customers c
ON l.customer_id = c.customer_id
GROUP BY c.customer_name;

SELECT c.customer_name,
       l.loan_amount,
       l.loan_status
FROM loan_applications l
JOIN customers c
ON l.customer_id = c.customer_id
WHERE l.loan_status = 'Approved';

SELECT c.customer_name,
       l.credit_score,
       l.loan_status
FROM loan_applications l
JOIN customers c
ON l.customer_id = c.customer_id
WHERE l.credit_score < 700;

