use online_bookstore;
-- total revenue-- 
SELECT SUM(o.quantity * b.price) AS total_revenue
FROM orders o
JOIN books b
ON o.book_id = b.book_id;
-- best selling books--  
SELECT b.title,
       SUM(o.quantity) AS total_sold
FROM orders o
JOIN books b
ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_sold DESC
LIMIT 10;
-- top customer-- 
SELECT c.name,
COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC; 

-- revenue by genre--  
SELECT b.genre,
SUM(o.quantity * b.price) AS revenue
FROM orders o
JOIN books b
ON o.book_id = b.book_id
GROUP BY b.genre
ORDER BY revenue DESC;

-- monthly sales trend--
SELECT MONTH(order_date) AS month,
SUM(quantity) AS total_books_sold
FROM orders
GROUP BY month
ORDER BY month;  