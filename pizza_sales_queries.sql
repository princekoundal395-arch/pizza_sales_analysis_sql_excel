SELECT ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales;

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

SELECT
    pizza_name,
    SUM(quantity) AS total_quantity_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;


SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS category_revenue,
    SUM(quantity) AS category_quantity
FROM pizza_sales
GROUP BY pizza_category
ORDER BY category_revenue DESC;

SELECT
    pizza_size,
    COUNT(*) AS orders_count,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_revenue DESC;


/* ---------------------------------------------------
   QUERY 7: Average Order Value
   Kya karta hai: Har order ka average value nikalta hai
   Business use: Customer spending pattern samajhna
--------------------------------------------------- */
SELECT
    ROUND(SUM(total_price) * 1.0 / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM pizza_sales;

SELECT
    HOUR(order_time) AS order_hour,
    COUNT(*) AS num_orders
FROM pizza_sales
GROUP BY order_hour
ORDER BY num_orders DESC;

SELECT
    order_id,
    SUM(quantity) AS pizzas_in_order,
    ROUND(SUM(total_price), 2) AS order_value
FROM pizza_sales
GROUP BY order_id
HAVING SUM(quantity) > 3
ORDER BY pizzas_in_order DESC;

SELECT DISTINCT
    pizza_name,
    pizza_size,
    unit_price
FROM pizza_sales
ORDER BY unit_price DESC
LIMIT 5;
