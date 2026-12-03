USE ecommerceD__B;
SHOW TABLES;

DESCRIBE customer;
DESC customer;

DESC orders;

DESC product;

DESC order_details;

DESC payment;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       orders.Order_Status
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID;

SELECT orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       orders.Order_Status,
       payment.Payment_ID,
       payment.Payment_Mode,
       payment.Payment_Status,
       payment.Transaction_Amount
FROM orders
INNER JOIN payment
ON orders.Order_ID = payment.Order_ID;

SELECT customer.Customer_Name,
       orders.Order_ID,
       product.Product_Name,
       order_details.Quantity,
       order_details.Price,
       orders.Order_Date
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID
INNER JOIN order_details
ON orders.Order_ID = order_details.Order_ID
INNER JOIN product
ON order_details.Product_ID = product.Product_ID;

SELECT * FROM order_details;

SELECT * FROM product;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID;

SELECT customer.Customer_ID,
       customer.Customer_Name
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
WHERE orders.Order_ID IS NULL;

SELECT product.Product_ID,
       product.Product_Name,
       product.Price,
       order_details.Order_ID,
       order_details.Quantity
FROM product
LEFT JOIN order_details
ON product.Product_ID = order_details.Product_ID;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       orders.Order_Status
FROM customer
RIGHT JOIN orders
ON customer.Customer_ID = orders.Customer_ID;

SELECT orders.Order_ID,
       orders.Customer_ID,
       customer.Customer_Name
FROM customer
RIGHT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
WHERE customer.Customer_ID IS NULL;

SELECT payment.Payment_ID,
       payment.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       payment.Payment_Mode,
       payment.Payment_Status,
       payment.Transaction_Amount
FROM orders
RIGHT JOIN payment
ON orders.Order_ID = payment.Order_ID;

SELECT customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       payment.Payment_Status
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID
INNER JOIN payment
ON orders.Order_ID = payment.Order_ID;

SELECT customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       orders.Order_Status
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       SUM(orders.Total_Amount) AS Total_Spent
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
GROUP BY customer.Customer_ID,
         customer.Customer_Name;
         
SELECT customer.Customer_ID,
       customer.Customer_Name,
       COUNT(orders.Order_ID) AS Total_Orders
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
GROUP BY customer.Customer_ID,
         customer.Customer_Name;
         
SELECT customer.Customer_ID,
       customer.Customer_Name,
       MAX(orders.Order_Date) AS Latest_Purchase_Date
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
GROUP BY customer.Customer_ID,
         customer.Customer_Name;
         
SELECT customer.Customer_Name,
       orders.Order_ID,
       orders.Order_Date,
       orders.Total_Amount,
       orders.Order_Status
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID;

SELECT product.Product_ID,
       product.Product_Name,
       SUM(order_details.Quantity) AS Total_Quantity_Sold,
       SUM(order_details.Quantity * order_details.Price) AS Total_Sales
FROM product
INNER JOIN order_details
ON product.Product_ID = order_details.Product_ID
GROUP BY product.Product_ID,
         product.Product_Name;
         
SELECT payment.Payment_Status,
       COUNT(payment.Payment_ID) AS Total_Payments,
       SUM(payment.Transaction_Amount) AS Total_Amount
FROM payment
GROUP BY payment.Payment_Status;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       SUM(orders.Total_Amount) AS Total_Spending
FROM customer
INNER JOIN orders
ON customer.Customer_ID = orders.Customer_ID
GROUP BY customer.Customer_ID,
         customer.Customer_Name
ORDER BY Total_Spending DESC;

SELECT customer.Customer_ID,
       customer.Customer_Name,
       COUNT(orders.Order_ID) AS Total_Orders
FROM customer
LEFT JOIN orders
ON customer.Customer_ID = orders.Customer_ID
GROUP BY customer.Customer_ID,
         customer.Customer_Name
ORDER BY Total_Orders DESC
LIMIT 1;