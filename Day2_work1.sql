use sqlday2;

CREATE TABLE p1 (
    pid INT PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    address VARCHAR(100),
    city VARCHAR(50),
    dept VARCHAR(50)
);

INSERT INTO p1 VALUES (1, 'Ravi', 'Kumar', '12 MG Road', 'Chennai', 'IT');
INSERT INTO p1 VALUES (2, 'Anita', 'Sharma', '45 Park Street', 'Bangalore', 'HR');
INSERT INTO p1 VALUES (3, 'Suresh', 'Rao', '9 Lake View', 'Hyderabad', 'IT');
INSERT INTO p1 VALUES (4, 'Meena', 'Iyer', '78 Temple Road', 'Madurai', 'IT');
INSERT INTO p1 VALUES (5, 'Arjun', 'Patel', '33 Ring Road', 'Ahmedabad', 'Sales');

select * from p1;

select firstname from p1 order by 5 desc;

select * from p1 order by firstname asc, city desc;

select * from p1 where dept="IT" order by lastname asc;


CREATE TABLE staff (
    id INT PRIMARY KEY,
    sname VARCHAR(50) NOT NULL,
    age INT,
    allowance DECIMAL(10,2),
    salary DECIMAL(10,2)
);

INSERT INTO staff VALUES (1, 'Karthik', 28, 5000, 35000);
INSERT INTO staff VALUES (2, 'Divya', 32, 6500, 42000);
INSERT INTO staff VALUES (3, 'Rahul', 25, 4000, 30000);
INSERT INTO staff VALUES (4, 'Priya', 35, 7000, 48000);
INSERT INTO staff VALUES (5, 'Manoj', 40, 8000, 55000);

select * from staff;

commit;
INSERT INTO staff VALUES (6, 'Sanjay', 29, 5500, 38000);
select * from staff;

delete from staff where id=3;






