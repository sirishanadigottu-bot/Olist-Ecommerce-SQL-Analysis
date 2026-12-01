1. Display all columns and all records from the customers table.
SELECT * FROM customers Limit 10;

2. Display only the customer_id, customer_city and customer_state columns from the customers table.
SELECT  customer_id,
        customer_city,
        customer_state
FROM customers;

3. Find all the unique customer states available in the dataset.
SELECT DISTINCT customer_state
FROM customers;

4. Display the first 10 records from the orders table.
SELECT * FROM orders LIMIT 10;

5. Find all orders where the order_status is 'delivered'.
SELECT * FROM orders
WHERE order_status = 'delivered'

6. Find all orders that are either 'shipped' or 'canceled'.
 SELECT * FROM orders
 WHERE order_status = 'shipped'
    OR order_status = 'canceled';
 
7. Display all customers who belong to the state 'SP'.
SELECT * FROM customers
WHERE customer_state = 'SP';


8. Display the orders in descending order of order_purchase_timestamp.
SELECT * FROM orders 
ORDER BY order_purchase_timestamp DESC;