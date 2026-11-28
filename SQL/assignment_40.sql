-- Question 40: GROUP BY and SUM
-- Calculate the total sales amount for each product using GROUP BY and SUM().

SELECT product_name, ROUND(SUM(amount), 2) AS total_amount
FROM sales
GROUP BY product_name;
