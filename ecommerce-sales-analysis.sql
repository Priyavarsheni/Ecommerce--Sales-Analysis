mysql> use ecommerce;
Database changed
mysql> show tables;
+---------------------+
| Tables_in_ecommerce |
+---------------------+
| customers           |
| orders              |
| products            |
+---------------------+
3 rows in set (0.084 sec)

mysql> select * from customers;
+-------------+---------------+-----------------+-----------+
| customer_id | customer_name | email           | city      |
+-------------+---------------+-----------------+-----------+
|         101 | Priya         | priya@gmail.com | Chennai   |
|         102 | Rahul         | rahul@gmail.com | Bangalore |
|         103 | Sneha         | sneha@gmail.com | Mumbai    |
|         104 | Arun          | arun@gmail.com  | Chennai   |
|         105 | Divya         | divya@gmail.com | Hyderabad |
+-------------+---------------+-----------------+-----------+
5 rows in set (0.011 sec)

mysql> select * from products;
+------------+--------------+-------------+----------+----------------+
| product_id | product_name | category    | price    | stock_quantity |
+------------+--------------+-------------+----------+----------------+
|        201 | Laptop       | Electronics | 55000.00 |             10 |
|        202 | Mobile       | Electronics | 20000.00 |             15 |
|        203 | Headphones   | Accessories |  1500.00 |             30 |
|        204 | Keyboard     | Accessories |  1000.00 |             25 |
|        205 | Shoes        | Fashion     |  2500.00 |             20 |
|        206 | T-Shirt      | Fashion     |   800.00 |             40 |
|        207 | Watch        | Accessories |  3000.00 |             12 |
|        208 | Tablet       | Electronics | 30000.00 |              8 |
+------------+--------------+-------------+----------+----------------+
8 rows in set (0.009 sec)

mysql> select * from orders;
+----------+-------------+------------+--------------+--------------+
| order_id | customer_id | order_date | total_amount | order_status |
+----------+-------------+------------+--------------+--------------+
|      301 |         101 | 2026-01-05 |     55000.00 | Delivered    |
|      302 |         102 | 2026-01-08 |     20000.00 | Delivered    |
|      303 |         103 | 2026-01-10 |      1500.00 | Pending      |
|      304 |         104 | 2026-01-12 |      2500.00 | Delivered    |
|      305 |         105 | 2026-01-15 |      3000.00 | Cancelled    |
|      306 |         101 | 2026-01-18 |     30000.00 | Delivered    |
|      307 |         102 | 2026-01-20 |      1000.00 | Pending      |
|      308 |         103 | 2026-01-22 |       800.00 | Delivered    |
+----------+-------------+------------+--------------+--------------+
8 rows in set (0.014 sec)

mysql> SELECT COUNT(*) AS total_customers
    -> FROM customers;
+-----------------+
| total_customers |
+-----------------+
|               5 |
+-----------------+
1 row in set (0.470 sec)

mysql> SELECT COUNT(*) AS total_products
    -> FROM products;
+----------------+
| total_products |
+----------------+
|              8 |
+----------------+
1 row in set (1.530 sec)

mysql> SELECT COUNT(*) AS total_orders
    -> FROM orders;
+--------------+
| total_orders |
+--------------+
|            8 |
+--------------+
1 row in set (0.009 sec)

mysql> SELECT DISTINCT order_status
    -> FROM orders;
+--------------+
| order_status |
+--------------+
| Delivered    |
| Pending      |
| Cancelled    |
+--------------+
3 rows in set (0.027 sec)

mysql> SELECT order_status, COUNT(*) AS total_orders
    -> FROM orders
    -> GROUP BY order_status;
+--------------+--------------+
| order_status | total_orders |
+--------------+--------------+
| Delivered    |            5 |
| Pending      |            2 |
| Cancelled    |            1 |
+--------------+--------------+
3 rows in set (0.038 sec)

mysql> SELECT MAX(price) AS highest_price
    -> FROM products;
+---------------+
| highest_price |
+---------------+
|      55000.00 |
+---------------+
1 row in set (0.323 sec)

mysql> SELECT MIN(price) AS lowest_price
    -> FROM products;
+--------------+
| lowest_price |
+--------------+
|       800.00 |
+--------------+
1 row in set (0.004 sec)

mysql> SELECT AVG(price) AS average_price
    -> FROM products;
+---------------+
| average_price |
+---------------+
|  14225.000000 |
+---------------+
1 row in set (0.014 sec)

mysql> SELECT product_name, category, price
    -> FROM products;
+--------------+-------------+----------+
| product_name | category    | price    |
+--------------+-------------+----------+
| Laptop       | Electronics | 55000.00 |
| Mobile       | Electronics | 20000.00 |
| Headphones   | Accessories |  1500.00 |
| Keyboard     | Accessories |  1000.00 |
| Shoes        | Fashion     |  2500.00 |
| T-Shirt      | Fashion     |   800.00 |
| Watch        | Accessories |  3000.00 |
| Tablet       | Electronics | 30000.00 |
+--------------+-------------+----------+
8 rows in set (0.006 sec)

mysql> SELECT SUM(total_amount) AS total_revenue
    -> FROM orders;
+---------------+
| total_revenue |
+---------------+
|     113800.00 |
+---------------+
1 row in set (0.240 sec)

mysql> SELECT SUM(total_amount) AS delivered_revenue
    -> FROM orders
    -> WHERE order_status = 'Delivered';
+-------------------+
| delivered_revenue |
+-------------------+
|         108300.00 |
+-------------------+
1 row in set (0.015 sec)

mysql> SELECT order_status, SUM(total_amount) AS total_revenue
    -> FROM orders
    -> GROUP BY order_status;
+--------------+---------------+
| order_status | total_revenue |
+--------------+---------------+
| Delivered    |     108300.00 |
| Pending      |       2500.00 |
| Cancelled    |       3000.00 |
+--------------+---------------+
3 rows in set (0.301 sec)

mysql> SELECT AVG(total_amount) AS average_order_value
    -> FROM orders;
+---------------------+
| average_order_value |
+---------------------+
|        14225.000000 |
+---------------------+
1 row in set (0.285 sec)

mysql> SELECT MAX(total_amount) AS highest_order_value
    -> FROM orders;
+---------------------+
| highest_order_value |
+---------------------+
|            55000.00 |
+---------------------+
1 row in set (0.301 sec)

mysql> SELECT MIN(total_amount) AS lowest_order_value
    -> FROM orders;
+--------------------+
| lowest_order_value |
+--------------------+
|             800.00 |
+--------------------+
1 row in set (0.011 sec)

mysql> SELECT
    ->     DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    ->     SUM(total_amount) AS monthly_revenue
    -> FROM orders
    -> GROUP BY DATE_FORMAT(order_date, '%Y-%m')
    -> ORDER BY sales_month;
+-------------+-----------------+
| sales_month | monthly_revenue |
+-------------+-----------------+
| 2026-01     |       113800.00 |
+-------------+-----------------+
1 row in set (0.304 sec)

    -> SELECT customers.customer_name, SUM(orders.total_amount) AS total_spent
    -> FROM customers
    -> JOIN orders
    -> ON customers.customer_id = orders.customer_id
    -> GROUP BY customers.customer_name;
+---------------+-------------+
| customer_name | total_spent |
+---------------+-------------+
| Priya         |    85000.00 |
| Rahul         |    21000.00 |
| Sneha         |     2300.00 |
| Arun          |     2500.00 |
| Divya         |     3000.00 |
+---------------+-------------+
5 rows in set (0.859 sec)

mysql>mysql> SELECT c.customer_name, COUNT(o.order_id) AS total_orders
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name;
+---------------+--------------+
| customer_name | total_orders |
+---------------+--------------+
| Priya         |            2 |
| Rahul         |            2 |
| Sneha         |            2 |
| Arun          |            1 |
| Divya         |            1 |
+---------------+--------------+
5 rows in set (0.010 sec)

mysql> SELECT c.customer_name, COUNT(o.order_id) AS total_orders
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name
    -> HAVING COUNT(o.order_id) > 1;
+---------------+--------------+
| customer_name | total_orders |
+---------------+--------------+
| Priya         |            2 |
| Rahul         |            2 |
| Sneha         |            2 |
+---------------+--------------+
3 rows in set (0.306 sec)

mysql> SELECT c.customer_name, SUM(o.total_amount) AS total_spent
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name
    -> ORDER BY total_spent DESC
    -> LIMIT 1;
+---------------+-------------+
| customer_name | total_spent |
+---------------+-------------+
| Priya         |    85000.00 |
+---------------+-------------+
1 row in set (0.302 sec)

mysql> SELECT c.customer_name, SUM(o.total_amount) AS total_spent
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> WHERE o.order_status = 'Delivered'
    -> GROUP BY c.customer_name;
+---------------+-------------+
| customer_name | total_spent |
+---------------+-------------+
| Priya         |    85000.00 |
| Rahul         |    20000.00 |
| Arun          |     2500.00 |
| Sneha         |      800.00 |
+---------------+-------------+
4 rows in set (0.012 sec)

mysql> SELECT c.customer_name, c.city, o.order_id
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> WHERE c.city = 'Chennai';
+---------------+---------+----------+
| customer_name | city    | order_id |
+---------------+---------+----------+
| Priya         | Chennai |      301 |
| Priya         | Chennai |      306 |
| Arun          | Chennai |      304 |
+---------------+---------+----------+
3 rows in set (0.012 sec)

mysql> SELECT c.customer_name, COUNT(o.order_id) AS total_orders
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name
    -> ORDER BY total_orders DESC
    -> LIMIT 1;
+---------------+--------------+
| customer_name | total_orders |
+---------------+--------------+
| Priya         |            2 |
+---------------+--------------+
1 row in set (0.011 sec)

mysql> SELECT c.customer_name, AVG(o.total_amount) AS avg_order_value
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name;
+---------------+-----------------+
| customer_name | avg_order_value |
+---------------+-----------------+
| Priya         |    42500.000000 |
| Rahul         |    10500.000000 |
| Sneha         |     1150.000000 |
| Arun          |     2500.000000 |
| Divya         |     3000.000000 |
+---------------+-----------------+
5 rows in set (0.297 sec)
mysql> SELECT * FROM order_items;
+---------+----------+------------+----------+------------+
| item_id | order_id | product_id | quantity | unit_price |
+---------+----------+------------+----------+------------+
|       1 |      301 |        201 |        1 |   55000.00 |
|       2 |      302 |        202 |        1 |   20000.00 |
|       3 |      303 |        203 |        1 |    1500.00 |
|       4 |      304 |        205 |        1 |    2500.00 |
|       5 |      305 |        207 |        1 |    3000.00 |
|       6 |      306 |        208 |        1 |   30000.00 |
|       7 |      307 |        204 |        1 |    1000.00 |
|       8 |      308 |        206 |        1 |     800.00 |
+---------+----------+------------+----------+------------+
8 rows in set (0.270 sec)

mysql> SELECT p.product_name, SUM(oi.quantity) AS total_sold
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> GROUP BY p.product_name;
+--------------+------------+
| product_name | total_sold |
+--------------+------------+
| Laptop       |          1 |
| Mobile       |          1 |
| Headphones   |          1 |
| Keyboard     |          1 |
| Shoes        |          1 |
| T-Shirt      |          1 |
| Watch        |          1 |
| Tablet       |          1 |
+--------------+------------+
8 rows in set (0.015 sec)

mysql> SELECT p.product_name,
    ->        SUM(oi.quantity * oi.unit_price) AS total_revenue
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> GROUP BY p.product_name;
+--------------+---------------+
| product_name | total_revenue |
+--------------+---------------+
| Laptop       |      55000.00 |
| Mobile       |      20000.00 |
| Headphones   |       1500.00 |
| Keyboard     |       1000.00 |
| Shoes        |       2500.00 |
| T-Shirt      |        800.00 |
| Watch        |       3000.00 |
| Tablet       |      30000.00 |
+--------------+---------------+
8 rows in set (0.018 sec)

mysql> SELECT p.product_name, SUM(oi.quantity) AS total_sold
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> GROUP BY p.product_name
    -> ORDER BY total_sold DESC
    -> LIMIT 1;
+--------------+------------+
| product_name | total_sold |
+--------------+------------+
| Laptop       |          1 |
+--------------+------------+
1 row in set (0.015 sec)

mysql> SELECT p.product_name,
    ->        SUM(oi.quantity * oi.unit_price) AS total_revenue
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> GROUP BY p.product_name
    -> HAVING SUM(oi.quantity * oi.unit_price) > 5000;
+--------------+---------------+
| product_name | total_revenue |
+--------------+---------------+
| Laptop       |      55000.00 |
| Mobile       |      20000.00 |
| Tablet       |      30000.00 |
+--------------+---------------+
3 rows in set (0.014 sec)

mysql> SELECT p.product_name,
    ->        AVG(oi.unit_price) AS avg_price
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> GROUP BY p.product_name;
+--------------+--------------+
| product_name | avg_price    |
+--------------+--------------+
| Laptop       | 55000.000000 |
| Mobile       | 20000.000000 |
| Headphones   |  1500.000000 |
| Keyboard     |  1000.000000 |
| Shoes        |  2500.000000 |
| T-Shirt      |   800.000000 |
| Watch        |  3000.000000 |
| Tablet       | 30000.000000 |
+--------------+--------------+
8 rows in set (0.009 sec)

mysql> SELECT p.product_name
    -> FROM products p
    -> LEFT JOIN order_items oi
    -> ON p.product_id = oi.product_id
    -> WHERE oi.product_id IS NULL;
Empty set (0.013 sec)

mysql> SELECT product_name, price
    -> FROM products
    -> ORDER BY price ASC
    -> LIMIT 1;
+--------------+--------+
| product_name | price  |
+--------------+--------+
| T-Shirt      | 800.00 |
+--------------+--------+
1 row in set (0.010 sec)

mysql> SELECT product_name, price
    -> FROM products
    -> ORDER BY price DESC
    -> LIMIT 1;
+--------------+----------+
| product_name | price    |
+--------------+----------+
| Laptop       | 55000.00 |
+--------------+----------+
1 row in set (0.012 sec)

mysql> SELECT category, SUM(stock_quantity) AS total_stock
    -> FROM products
    -> GROUP BY category;
+-------------+-------------+
| category    | total_stock |
+-------------+-------------+
| Electronics |          33 |
| Accessories |          67 |
| Fashion     |          60 |
+-------------+-------------+
3 rows in set (0.012 sec)

mysql> SELECT category, AVG(price) AS avg_price
    -> FROM products
    -> GROUP BY category;
+-------------+--------------+
| category    | avg_price    |
+-------------+--------------+
| Electronics | 35000.000000 |
| Accessories |  1833.333333 |
| Fashion     |  1650.000000 |
+-------------+--------------+
3 rows in set (0.016 sec)
mysql> SELECT customer_id, SUM(total_amount) AS total_spent
    -> FROM orders
    -> GROUP BY customer_id
    -> ORDER BY total_spent DESC
    -> LIMIT 3;
+-------------+-------------+
| customer_id | total_spent |
+-------------+-------------+
|         101 |    85000.00 |
|         102 |    21000.00 |
|         105 |     3000.00 |
+-------------+-------------+
3 rows in set (0.052 sec)

mysql> SELECT customer_id, SUM(total_amount) AS total_spent
    -> FROM orders
    -> GROUP BY customer_id
    -> HAVING SUM(total_amount) > (
    ->     SELECT AVG(customer_total)
    ->     FROM (
    ->         SELECT SUM(total_amount) AS customer_total
    ->         FROM orders
    ->         GROUP BY customer_id
    ->     ) AS avg_table
    -> );
+-------------+-------------+
| customer_id | total_spent |
+-------------+-------------+
|         101 |    85000.00 |
+-------------+-------------+
1 row in set (0.312 sec)

mysql> SELECT c.customer_name, o.order_status,
    ->        SUM(o.total_amount) AS total_amount
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name, o.order_status;
+---------------+--------------+--------------+
| customer_name | order_status | total_amount |
+---------------+--------------+--------------+
| Priya         | Delivered    |     85000.00 |
| Rahul         | Delivered    |     20000.00 |
| Rahul         | Pending      |      1000.00 |
| Sneha         | Pending      |      1500.00 |
| Sneha         | Delivered    |       800.00 |
| Arun          | Delivered    |      2500.00 |
| Divya         | Cancelled    |      3000.00 |
+---------------+--------------+--------------+
7 rows in set (0.282 sec)

mysql> SELECT customer_id,
    ->        SUM(total_amount) AS total_spent,
    ->        RANK() OVER (ORDER BY SUM(total_amount) DESC) AS customer_rank
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+-------------+---------------+
| customer_id | total_spent | customer_rank |
+-------------+-------------+---------------+
|         101 |    85000.00 |             1 |
|         102 |    21000.00 |             2 |
|         105 |     3000.00 |             3 |
|         104 |     2500.00 |             4 |
|         103 |     2300.00 |             5 |
+-------------+-------------+---------------+
5 rows in set (0.058 sec)

mysql> SELECT customer_id,
    ->        SUM(total_amount) AS total_spent,
    ->        DENSE_RANK() OVER (ORDER BY SUM(total_amount) DESC) AS customer_rank
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+-------------+---------------+
| customer_id | total_spent | customer_rank |
+-------------+-------------+---------------+
|         101 |    85000.00 |             1 |
|         102 |    21000.00 |             2 |
|         105 |     3000.00 |             3 |
|         104 |     2500.00 |             4 |
|         103 |     2300.00 |             5 |
+-------------+-------------+---------------+
5 rows in set (0.028 sec)

mysql> SELECT order_date,
    ->        total_amount,
    ->        SUM(total_amount) OVER (ORDER BY order_date) AS running_total
    -> FROM orders;
+------------+--------------+---------------+
| order_date | total_amount | running_total |
+------------+--------------+---------------+
| 2026-01-05 |     55000.00 |      55000.00 |
| 2026-01-08 |     20000.00 |      75000.00 |
| 2026-01-10 |      1500.00 |      76500.00 |
| 2026-01-12 |      2500.00 |      79000.00 |
| 2026-01-15 |      3000.00 |      82000.00 |
| 2026-01-18 |     30000.00 |     112000.00 |
| 2026-01-20 |      1000.00 |     113000.00 |
| 2026-01-22 |       800.00 |     113800.00 |
+------------+--------------+---------------+
8 rows in set (0.291 sec)

mysql> SELECT
    ->     sales_month,
    ->     monthly_revenue,
    ->     LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_month
    -> FROM (
    ->     SELECT
    ->         DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    ->         SUM(total_amount) AS monthly_revenue
    ->     FROM orders
    ->     WHERE order_status = 'Delivered'
    ->     GROUP BY sales_month
    -> ) AS monthly_data;
+-------------+-----------------+----------------+
| sales_month | monthly_revenue | previous_month |
+-------------+-----------------+----------------+
| 2026-01     |       108300.00 |           NULL |
+-------------+-----------------+----------------+
1 row in set (0.042 sec)

mysql> SELECT
    ->     customer_id,
    ->     SUM(total_amount) AS total_spent,
    ->     ROUND(
    ->         SUM(total_amount) * 100 /
    ->         SUM(SUM(total_amount)) OVER (), 2
    ->     ) AS percentage
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+-------------+------------+
| customer_id | total_spent | percentage |
+-------------+-------------+------------+
|         101 |    85000.00 |      74.69 |
|         102 |    21000.00 |      18.45 |
|         103 |     2300.00 |       2.02 |
|         104 |     2500.00 |       2.20 |
|         105 |     3000.00 |       2.64 |
+-------------+-------------+------------+
5 rows in set (0.297 sec)

mysql> SELECT
    ->     c.customer_name,
    ->     COUNT(o.order_id) AS total_orders
    -> FROM customers c
    -> JOIN orders o
    -> ON c.customer_id = o.customer_id
    -> GROUP BY c.customer_name
    -> ORDER BY total_orders DESC;
+---------------+--------------+
| customer_name | total_orders |
+---------------+--------------+
| Priya         |            2 |
| Rahul         |            2 |
| Sneha         |            2 |
| Arun          |            1 |
| Divya         |            1 |
+---------------+--------------+
5 rows in set (0.013 sec)

mysql> SELECT
    ->     ROUND(
    ->         COUNT(CASE WHEN order_status = 'Delivered' THEN 1 END)
    ->         * 100.0 / COUNT(*), 2
    ->     ) AS delivered_percentage
    -> FROM orders;
+----------------------+
| delivered_percentage |
+----------------------+
|                62.50 |
+----------------------+
1 row in set (0.011 sec)
> SELECT p.product_name,
    ->        SUM(oi.quantity * oi.unit_price) AS revenue
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> JOIN orders o ON oi.order_id = o.order_id
    -> WHERE o.order_status = 'Delivered'
    -> GROUP BY p.product_name
    -> ORDER BY revenue DESC
    -> LIMIT 1;
+--------------+----------+
| product_name | revenue  |
+--------------+----------+
| Laptop       | 55000.00 |
+--------------+----------+
1 row in set (0.309 sec)

mysql> SELECT p.category,
    ->        SUM(oi.quantity * oi.unit_price) AS revenue
    -> FROM products p
    -> JOIN order_items oi ON p.product_id = oi.product_id
    -> JOIN orders o ON oi.order_id = o.order_id
    -> WHERE o.order_status = 'Delivered'
    -> GROUP BY p.category
    -> ORDER BY revenue DESC;
+-------------+-----------+
| category    | revenue   |
+-------------+-----------+
| Electronics | 105000.00 |
| Fashion     |   3300.00 |
+-------------+-----------+
2 rows in set (0.015 sec)

mysql> SELECT c.customer_name,
    ->        SUM(oi.quantity * oi.unit_price) AS total_spent
    -> FROM customers c
    -> JOIN orders o ON c.customer_id = o.customer_id
    -> JOIN order_items oi ON o.order_id = oi.order_id
    -> WHERE o.order_status = 'Delivered'
    -> GROUP BY c.customer_name
    -> ORDER BY total_spent DESC
    -> LIMIT 5;
+---------------+-------------+
| customer_name | total_spent |
+---------------+-------------+
| Priya         |    85000.00 |
| Rahul         |    20000.00 |
| Arun          |     2500.00 |
| Sneha         |      800.00 |
+---------------+-------------+
4 rows in set (0.008 sec)

mysql> SELECT p.product_name,
    ->        COALESCE(SUM(oi.quantity), 0) AS total_sold
    -> FROM products p
    -> LEFT JOIN order_items oi ON p.product_id = oi.product_id
    -> LEFT JOIN orders o
    -> ON oi.order_id = o.order_id
    -> AND o.order_status = 'Delivered'
    -> GROUP BY p.product_id, p.product_name
    -> ORDER BY total_sold ASC;
+--------------+------------+
| product_name | total_sold |
+--------------+------------+
| Laptop       |          1 |
| Mobile       |          1 |
| Headphones   |          1 |
| Keyboard     |          1 |
| Shoes        |          1 |
| T-Shirt      |          1 |
| Watch        |          1 |
| Tablet       |          1 |
+--------------+------------+
8 rows in set (0.312 sec)

mysql> SELECT
    ->     ROUND(
    ->         SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END)
    ->         * 100.0 / COUNT(*), 2
    ->     ) AS delivery_percentage
    -> FROM orders;
+---------------------+
| delivery_percentage |
+---------------------+
|               62.50 |
+---------------------+
1 row in set (0.014 sec)

mysql> SELECT
    ->     DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ->     SUM(oi.quantity * oi.unit_price) AS revenue
    -> FROM orders o
    -> JOIN order_items oi ON o.order_id = oi.order_id
    -> WHERE o.order_status = 'Delivered'
    -> GROUP BY sales_month
    -> ORDER BY revenue DESC
    -> LIMIT 1;
+-------------+-----------+
| sales_month | revenue   |
+-------------+-----------+
| 2026-01     | 108300.00 |
+-------------+-----------+
1 row in set (0.016 sec)