create database orderdb;
use orderdb;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount INT,
    status VARCHAR(20)
);

INSERT INTO orders VALUES (101, 1, '2025-01-10', 2500, 'Placed');
INSERT INTO orders VALUES (102, 2, '2025-01-12', 4500, 'Shipped');
INSERT INTO orders VALUES (103, 3, '2025-01-15', 1800, 'Delivered');
INSERT INTO orders VALUES (104, 4, '2025-01-18', 3200, 'Placed');
INSERT INTO orders VALUES (105, 5, '2025-01-20', 5000, 'Cancelled');

set SQL_SAFE_UPDATES=0;
set autocommit=0;

start transaction;
INSERT INTO orders VALUES (106, 1, '2025-01-22', 2700, 'Delivered');
savepoint sp1;

INSERT INTO orders VALUES (107, 2, '2025-01-25', 3900, 'Placed');
savepoint sp2;

INSERT INTO orders VALUES (108, 3, '2025-01-28', 2100, 'Shipped');
savepoint sp3;

INSERT INTO orders VALUES (109, 4, '2025-02-01', 4600, 'Delivered');
savepoint sp4;

INSERT INTO orders VALUES (110, 5, '2025-02-05', 1500, 'Placed');
savepoint sp5;

select * from orders;
rollback to sp2;
commit;

