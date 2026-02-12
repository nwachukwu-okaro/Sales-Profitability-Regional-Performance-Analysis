 Select * from sales_data
  ALTER TABLE sales_data ALTER COLUMN sales_date TYPE DATE 
using to_date(sales_date, 'MM-DD-YYYY'); --- to change sale_date type from varchar to date


 --TIME-PROFIT ANALYSIS
 --Question 1 :Write a query that returns the total profit made by BuyBuy from 1Q11 to 4Q16 (all quarters of every year).
 
 ;with profits as 
 (SELECT sales_year,
 EXTRACT(MONTH FROM sales_date)as month
 FROM sales_data
  GROUP BY sales_year,month
 ORDER BY  sales_year asc)

 Select sales_year,
CASE 
WHEN month BETWEEN 1 AND 3 THEN 'Q1'
WHEN month BETWEEN 4 AND 6 THEN 'Q2'
WHEN month BETWEEN 7 AND 9 THEN 'Q3'
ELSE 'Q4'
END AS Quarter,
SUM(revenue)- SUM(cost) as profit
From sales_data
Join profits
Using (sales_year)
GROUP BY quarter,sales_year;


--QUESTION 2 Write queries that return the total profit made by BuyBuy in Q2 of every year from 2011 to 2016.
 ;with profits as 
 (SELECT sales_year,
 EXTRACT(MONTH FROM sales_date)as month,
  SUM(revenue)- SUM(cost) as profit
 FROM sales_data
  GROUP BY sales_year,month),
cal as ( 
 Select sales_year,profit,
CASE 
WHEN month BETWEEN 1 AND 3 THEN 'Q1'
WHEN month BETWEEN 4 AND 6 THEN 'Q2'
WHEN month BETWEEN 7 AND 9 THEN 'Q3'
ELSE 'Q4'
END AS Quarter
From sales_data
Join profits
Using (sales_year)
Where Quarter = 'Q2'
GROUP BY sales_year,quarter,profit)

SELECT sales_year,Quarter,profit
FROM sales_data
JOIN cal
Using (month)
WHERE Quarter = 'Q2'

Join cal
USING (sales_year)
WHERE quarter = 'Q2';



--QUESTION 3 write a query to return annual profit made by buybuy from 2011 to 2016


SELECT sales_year,
 EXTRACT(MONTH FROM sales_date)as months,
  SUM(revenue)- SUM(cost) as profit
 FROM sales_data 
 GROUP BY 
CASE 
WHEN months BETWEEN 1 AND 3 THEN 'Q1'
WHEN months BETWEEN 4 AND 6 THEN 'Q2'
WHEN months BETWEEN 7 AND 9 THEN 'Q3'
ELSE 'Q4'
END 

 
-- 2. Region-Profit Analysis
-- Question 1:  Write 2 queries that return the countries where BuyBuy has made the most profit and also the least profit of 
--all-time. Your query must display both results on the same out

SElect cus_country,
SUM(revenue)-SUM(cost) as profit
FROM sales_data
Group By cus_country


SELECT Cus
Max(profit) as max_profit,
Min(profit) as min_profit
FROM (SELECT cus_country,
SUM(revenue)- SUM(cost) as profit
FROM sales_data
GROUP BY cus_country) as profit
GROUP BY cus_country,profit

SELECT cus_country,
MAX(Profit) as Highest_Profit,
MIN(profit)Least_profit
FROM sales_data
Join p
USING (cus_country)



GROUP BY cus_country
HAVING profit = (Select MAX(profit) from sales_data)
ORDER BY profit desc

SELECT customer_id, MAX(amount) max_amount_at_a_time
FROM payment
GROUP BY 1
HAVING MAX(amount) < (SELECT MAX(amount) FROM payment)



	
