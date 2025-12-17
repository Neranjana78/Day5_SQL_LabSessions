create database customerdb;
use customerdb;

CREATE TABLE customer (
    customerid INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    address VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO customer VALUES (1, 'Ramesh', 30, '12 Anna Nagar', 'Chennai');
INSERT INTO customer VALUES (2, 'Suresh', 28, '45 T Nagar', 'Chennai');
INSERT INTO customer VALUES (3, 'Kavya', 35, '78 Velachery', 'Chennai');
INSERT INTO customer VALUES (4, 'Anita', 26, '9 Adyar', 'Chennai');
INSERT INTO customer VALUES (5, 'Vikram', 40, '33 Mylapore', 'Chennai');

set SQL_SAFE_UPDATES=0;
update customer set city="Bengaluru" where customerid=2;
update customer set city="Mumbai" where customerid=4;

select * from customer;

alter table customer add email varchar(255);

update customer set email="abc@gmail.com" where customerid=1;
update customer set email="efg@gmail.com" where customerid=2;
update customer set email="hij@gmail.com" where customerid=3;
update customer set email="klm@gmail.com" where customerid=4;
update customer set email="nop@gmail.com" where customerid=5;

select name, email, city from customer where city="chennai";


