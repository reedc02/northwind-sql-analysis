-- Northwind Traders SQL Analysis Queries
-- (Data from Kaggle: Northwind Database)


-- Big Question: How is Northwind Traders performing across revenue, customers, employees, and fulfillment? Are there any 
-- compliance or operational red flags to note?


-- Query 1) Total Revenue by Country 
-- Main question: Which countries generate the most revenue? (Revenue = unit_price * quantity * (1 - discount))

SELECT
    o.ship_country,
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount)), 2) AS total_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.ship_country
ORDER BY total_revenue DESC;


-- Query 2) Top 10 Customers by Revenue
-- Main question: Which customers drive the most revenue?

SELECT
    o.customer_id,
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount)), 2) AS total_revenue,
    ROUND(AVG(od.unit_price * od.quantity * (1 - od.discount)), 2) AS avg_order_line_value
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.customer_id
ORDER BY total_revenue DESC
LIMIT 10;


-- Query 3) Revenue and Order Volume by Employee 
-- Main question: Which employees are handling the most orders and creating the most revenue?

SELECT
    o.employee_id,
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount)), 2) AS total_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.employee_id
ORDER BY total_revenue DESC;


-- Query 4) Monthly Revenue Trend 
-- Main question: How does revenue trend by month over the 1996-1998 period?

SELECT
    STRFTIME('%Y', o.order_date)                            AS year,
    STRFTIME('%m', o.order_date)                            AS month,
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount)), 2) AS total_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY year, month
ORDER BY year, month;


-- Query 5) Late Shipments
-- Main question: Which orders shipped after their required date?

SELECT
    order_id,
    customer_id,
    employee_id,
    order_date,
    required_date,
    shipped_date,
    JULIANDAY(shipped_date) - JULIANDAY(required_date)      AS days_late
FROM orders
WHERE shipped_date > required_date
ORDER BY days_late DESC;


-- Query 6) High Discount Audit
-- Main question: Which order line items carried discounts above 20%?

SELECT
    od.order_id,
    o.customer_id,
    o.employee_id,
    od.product_id,
    od.unit_price,
    od.quantity,
    od.discount,
    ROUND(od.unit_price * od.quantity * od.discount, 2)     AS discount_amount,
    ROUND(od.unit_price * od.quantity * (1 - od.discount), 2) AS net_revenue
FROM order_details od
JOIN orders o ON od.order_id = o.order_id
WHERE od.discount > 0.20
ORDER BY discount_amount DESC;


-- Query 7) Unshipped Orders 
-- Main question: Which orders have no shipped date recorded?

SELECT
    order_id,
    customer_id,
    employee_id,
    order_date,
    required_date,
    shipped_date
FROM orders
WHERE shipped_date IS NULL
ORDER BY order_date;