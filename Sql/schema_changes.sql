CREATE DATABASE online_bookstore;
USE online_bookstore;
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50)
);
CREATE TABLE books (
    book_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2)
);

select * from orders;
SHOW CREATE TABLE orders;
ALTER TABLE orders
DROP FOREIGN KEY orders_ibfk_1;
alter table customers
drop column age;
alter table customers
drop column gender;
ALTER TABLE customers
ADD COLUMN email VARCHAR(200);
alter table  customers
add column Phone int(12);
alter table customers
add column Country varchar(200);
ALTER TABLE customers
MODIFY COLUMN city VARCHAR(200);
select  * from customers;
ALTER TABLE customers
MODIFY COLUMN Phone VARCHAR(15);

ALTER TABLE customers
MODIFY Phone VARCHAR(50);

alter table orders
drop column payment_mode;
alter table orders
ADD COLUMN Total_amount INT;
desc orders;
ALTER TABLE orders
MODIFY Total_amount DECIMAL(10,2);

alter table orders
modify quantity int(50);

alter table orders
modify order_id varchar(15);

alter table orders
modify customer_id varchar(15);

alter table orders
modify book_id varchar(15);

drop table orders;

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    book_id VARCHAR(20),
    quantity INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

drop table books;
CREATE TABLE books (
    book_id VARCHAR(20) PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    genre varchar (100),
    published_year YEAR,
    price DECIMAL(10,2),
    stock INT
);
ALTER TABLE books
MODIFY published_year INT;
desc books;
desc customers;
desc orders;
ALTER TABLE customers
MODIFY COLUMN customer_id VARCHAR(20);

ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

ALTER TABLE orders
ADD CONSTRAINT fk_books
FOREIGN KEY (book_id)
REFERENCES books(book_id);

SHOW CREATE TABLE orders;
desc orders;
